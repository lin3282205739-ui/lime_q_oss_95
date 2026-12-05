/*
 * Copyright (C) 2012 ARM Limited
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 * Author: Will Deacon <will.deacon@arm.com>
 *
 * This supplies .note.* sections to go into the PT_NOTE inside the vDSO text.
 * Here we can supply some information useful to userland.
 */

#include <linux/uts.h>
#include <linux/version.h>
#include <linux/elfnote.h>
#include <linux/build-salt.h>

ELFNOTE_START(Linux, 0, "a")
	.long LINUX_VERSION_CODE
ELFNOTE_END

/*
 * [v20] clang's integrated assembler requires that a section keeps the
 * same flags across every reference. The .note.Linux section above is
 * opened with "a" (SHF_ALLOC), but BUILD_SALT expands to ELFNOTE(),
 * whose ELFNOTE_START() passes empty flags, producing
 *
 *   error: changed section flags for .note.Linux, expected: 0x2
 *
 * Open the salt note with the same "a" flags instead.
 */
ELFNOTE_START(Linux, LINUX_ELFNOTE_BUILD_SALT, "a")
	.asciz CONFIG_BUILD_SALT
ELFNOTE_END
