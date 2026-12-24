Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65232606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kNKc/y1I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTJKB3LS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D8BF606EB;
	Thu, 24 Dec 2026 15:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d3ZotoLTewy8; Thu, 24 Dec 2026 15:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3EBAC60AC7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124536;
	b=tWgw4gchrGswEkSNuarJD0tVkd4OHzWJmpC+asgDiU1lks2IL2edmsqBFtEPWyJq8Vbn
	 nGvRy0sXZRTBMm8tPd1n5TIH87Rvy6At9/McHytgxFoO9H4MIRW9wuMImvqbD8GYemOfN
	 RHFccVL1VRXM8YWZ5uf7kjWeF9juANAKHSoCeowbkaiKjU5ugNbwLYaAN6oLulOSDUCOP
	 pQ9zPCysHftTQZDdHDp2psswCVCaTrY8xT5s3MXBn5Vv3Q1JSC84CNIbALzdnvw9LW6gq
	 8eCGd6glvZvffm/Sq4pz1bJSkYnli0SUWMvxObBzgT6l8LNmh6y3raOwoRx0ZeS+oeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=my8k1q3Y+eUuGVHK4qOcZ5TzgcT7r5C/I5J61h5WJ3U=;
	b=LXVBrOqpVmTK6q5oKldyA9WAEU5R6oJKppESgydCEInA7DTcpI5dHgBx6bgAKkm65erj
	 Mv4DT7sN9KMB94E6kkvUmNibIle3CSSqfMMevpPXUd5IUPaMq9FI0oavCDJLcCpCgDuwB
	 afejDfUHlUTg63jsZ4fT1Zg0W7pCgMHy+cFyqkjs4yymhP2AOLRu6w+USR7m5fx/BZkPf
	 cz/p7opGuh78sPh7lkaMzYhvR91m2ssIa0GzUKp5o8QcwgFKRGtGdRzNZ/R34IoxKetoN
	 mUNWG6gdckgcsRKnv/5QOL389bqEHIYtvzy5eLJdvFTggWeveisqTXUd68PTswBjCQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124536;
	bh=my8k1q3Y+eUuGVHK4qOcZ5TzgcT7r5C/I5J61h5WJ3U=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kNKc/y1Ic4XZi+6Vy7pCA5I72hitEtmkRFsJMBX9tMLTk06Mf3cFt6DSfV+cI9mpR
	 /ib6RPrmddZEiI1tEheulAVbIX5hQoGCxcQi6naIr32GSmYZL15MdxmUfnvrYVv7QW
	 rEFCkzXXZhKUIhRIZQmVbVeYnn6I03GQkaOJqIO/f1d/n+g552K4b4DnVKnlOQMxWt
	 mWxq8L6kTJypnX1xRD4QzBB2eJiDUZ4j+6E4iiLT5pZhoaZ3RBx4H2MFkxYnxQ+iP6
	 2pPQpp/b7zQr5bfK+akffW1Bkb+RSUIk8Jk5fvl6RsPnI9qt3id/xu/Ep0lrdwMafa
	 XFH9EB/XeG8LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EBAC60AC7;
	Thu, 24 Dec 2026 15:02:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AA3FA6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:37:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9017180CB6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:37:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p9mXMBEBv-AR for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:37:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0CF9B80BE5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=anhtuanpm3939@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xTJKB3LS
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CF9B80BE5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:37:13 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 90E80847DD; Thu, 24 Dec 2026 07:37:11 +0100 (CET)
Received: from mail-qk1-x72b.google.com (mail-qk1-x72b.google.com
 [IPv6:2607:f8b0:4864:20::72b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 50B6E8056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 07:37:04 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=anhtuanpm3939@gmail.com
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-94c649bfeb0so235242585a.3
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 22:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798094223; x=1798699023; darn=lists.denx.de;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=my8k1q3Y+eUuGVHK4qOcZ5TzgcT7r5C/I5J61h5WJ3U=;
 b=xTJKB3LStFm79kcsdllQO/cffyNw0RV/h0HkIkzy7F/BjVCxkdErqnkoAG4J2wi/Su
 vno+5ZeynUTN2c8Oq0Gk6SAP4ty/LIr7AelOKtgIKOVQiRICAgXs81jWzChoycye/I7k
 X4+nMZ1McLOQ87vzZ59Z3HKqakNPQYkCpKHjhOFpmdCRx04xauI/VCuLyh6tWQL1MWiB
 50PyKPFtL1cCKrw0PFNKB7J6pSw8WkUH5rdA+tob/oibT3MTC8CaOthE1bsRUFtNyMf5
 37q9WZI01RvjSVKIuj9tzsMzorS3casyMq5Ha6jG7jKy7K7e+PFeoVBfKhcmWwDxZtk9
 qcgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798094223; x=1798699023;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=my8k1q3Y+eUuGVHK4qOcZ5TzgcT7r5C/I5J61h5WJ3U=;
 b=Fjv9/XXCZnyn4V4XvL9ovB26ozSmQt8WIk2wUGz2RBzEL5rgJbS99j1PEXwTHl0pUl
 OCh6qbbBtU4oIswETJQSXc3I8MCijyAejv+OhAukBgX7wQNcOaacITsU3wHWeBUd/ecW
 EEXg0OHrzmaPm6ZejuAf7RW+bMUmwYlwS5hqmEfGqQvAdGOu0SoVrcHw43j3N3DYVWN3
 Eodd4P1k+p4c1OIOeaTXxONpVtHiyx5fDRkwjeW92Rb7r+euZpeQsU32lxgpqQ4248AV
 Q/Kl8BYJhLGiP6Murh/D3EGFVXI7XLVaW+DhF+SAXHD7y2j79a9o4qTSjbdfnXL97xgm
 3Yzg==
X-Gm-Message-State: AB4q+uEzMinuzWM6ZyTmc+eZ5fV/bTy2T/AGc9ZAJmw+yKkPtu1Z+a9M
 XsxiKWKfw/YhDz8emVm3acMj4FTpXk4ePh0noGiuijedE2l3uS6+I5Fw4JxxLVoMf2oVRQZV9OC
 jb0LGI5MbSW94i4KOwSyXBFX/xUDp/wEBHRGN
X-Gm-Gg: AZFdTZfeQwAltqIVpfX98iHEqgZKXra9Duj0zW8eAYQ+zxGR5nPmSVQBANLTebWewVE
 in1F5nbsNrcKqsO99jqKRUgqAUWyockwxh4LjekxJyg8llJR63NU3kkd+SNWV4jB3/SWYWY0O4E
 bSwHwo2sMB1MNBBS5Iu42Pl25hk7EtBERLAG5Ashqj3GMnB2T6GOsdtPs2ojO1DkgP09rl06AG4
 nxxfbsuOIpRtb47+El3BjL4S2OZpn/uLcDHekCHimtE2WLug2WCW0VJ1nGnAk0/5wEznhq9n3aP
 bw01RC0BTbdL6nRf497Tqcg4ZxEwunc6cwRBcBvdI6II3H31XZfvNCqvF6a8n48TlrsSxq82vu5
 EdrIoOQiTObQXAaVE873rlkMGtVv1SWeT6esX8Jde3NPChkgA6UI8OL3t2ooW5ZoBMcElwPE7ON
 PYIdWIlRWw+MuUo+2hHLpkOBWAI3QahMOINrERIDHSIlhdoBURkTnXPOc1xpufIysBYJrW9YfBu
 MxG6eTpiF5MRiOjuhbamSdg2OdGOFUH4+cmotVymlaWp75gITdgaxvw6vh9LQzEgLh+rDg3lAOX
 hxbfTIRYeOAq+C7JGf2MxHYkoHEvpvhvTJ/CrSq+eQ==
X-Received: by 2002:a05:620a:408b:b0:94a:d021:420e with SMTP id
 af79cd13be357-9562c004164mr1422023885a.19.1798094222861; Wed, 23 Dec 2026
 22:37:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 01:37:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?VHXhuqVuIFbDtSBMw6ogQW5o?= <anhtuanpm3939@gmail.com>
Date: Thu, 24 Dec 2026 01:37:01 -0500
X-Gm-Features: Aa3M54qXSGWgoTV-8b9oQWrgP0aJOjCUxJswlgbb9_IWViIrfKpznofciY2Fvtw
Message-ID: <CAF8p9v8t5QTZvZ=61OUWmYwpEy_uT8pjGBtSPuiQZ1Wwg1B0EQ@mail.gmail.com>
Subject: [Security] Three verified memory-safety / DoS bugs in Btrfs, GPT, and
 DHCPv6 (U-Boot 2027.01-rc5)
To: u-boot@lists.denx.de
Cc: trini@konsulko.com
Content-Type: text/plain; charset="UTF-8"
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello U-Boot Maintainers and Tom,

I am reporting three verified memory-safety and denial-of-service bugs in
Das U-Boot (tested on master commit 904d52b8 / 2027.01-rc5, Sandbox build
with CONFIG_ASAN=y and CONFIG_FS_BTRFS=y). Each issue includes root-cause
analysis, local Sandbox reproduction output, and a suggested fix.

Researcher: Vo Le Anh Tuan (Swinburne University of Technology)
Contact:    anhtuanpm3939@gmail.com

========================================================================
1. [High] Btrfs inline-extent copy-out heap overflow
   File: fs/btrfs/inode.c:361-418 (lines 377 & 414)
========================================================================

Root Cause:
In btrfs_read_extent_inline() (fs/btrfs/inode.c:361), data is copied into
`dest` using a length derived from on-disk metadata with no upper bound
against the destination buffer capacity:
- Compressed path (line 414): `memcpy(dest, dbuf, dsize);` where `dsize`
  is `btrfs_file_extent_ram_bytes` (line 384, unvalidated).
- Uncompressed path (line 377): `read_extent_buffer(..., dest, ..., csize);`
  where `csize` is the inline item length (up to nodesize, default 16 KiB).

Caller read_and_truncate_page() (fs/btrfs/inode.c:633-647) allocates
`buf = malloc_cache_aligned(sectorsize)` (default 4 KiB). When a file has
an unaligned i_size (taking the trailing branch at btrfs_file_read:780)
and on-disk ram_bytes (or csize) exceeds sectorsize, btrfs_read_extent_inline
overflows the 4 KiB heap buffer. Note that btrfs_readlink() (line 55)
already checks `ram_bytes >= sectorsize`, confirming the field is untrusted.

Local Sandbox Verification (904d52b8, 128 MiB btrfs -s 4096 -n 16384):
- Control image (unpatched inline zlib file `xzbig`, ram_bytes = 1039):
    host bind 0 btrfs_poc.img; load host 0:0 0x1000000 /xzbig
    => 1039 bytes read in 0 ms (exit 0)
- Patched image (both DUP leaves patched: ram_bytes 1039 -> 1048576 with
  valid leaf CRC32C):
    host bind 0 btrfs_overflow.img; ls host 0:0 /; load host 0:0
0x1000000 /xzbig
    => common/dlmalloc.c:816: do_check_inuse_chunk: Assertion `inuse(p)' failed.
       ### ERROR ### Please RESET the board ### (exit 1)

(Note: U-Boot Sandbox uses its own dlmalloc rather than ASan's allocator,
so the heap corruption manifests as dlmalloc's chunk assertion failure
rather than an ASan heap-buffer-overflow shadow report.)

Suggested Fix:
Pass the destination buffer capacity into btrfs_read_extent_inline() (or
validate `ram_bytes <= sectorsize` and `csize <= sectorsize`) and reject
inline extents exceeding the destination buffer before memcpy /
read_extent_buffer.

========================================================================
2. [Medium] GPT entries * entry_size 32-bit integer overflow -> OOB read
   File: disk/part_efi.c:1180 & :266
========================================================================

Root Cause:
In alloc_read_gpt_entries() (disk/part_efi.c:1180):
    count = le32_to_cpu(pgpt_head->num_partition_entries) *
            le32_to_cpu(pgpt_head->sizeof_partition_entry);

Both operands are 32-bit unsigned integers, so the product wraps modulo
2^32 before widening to size_t. When num_partition_entries = 0x02000001
and sizeof_partition_entry = 128, `count` wraps to 128 bytes. The GPT
entry-array CRC32 check runs over the same truncated 128-byte buffer and
succeeds. Subsequent callers such as part_print_efi() (disk/part_efi.c:264)
iterate up to the raw le32_to_cpu(num_partition_entries) (~33.5M) over the
128-byte allocation, causing out-of-bounds reads and SEGV.

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y):
Image `gpt_overflow.img` with valid protective MBR, valid GPT header CRC32,
valid 128-byte entry-array CRC32, num_partition_entries = 0x02000001,
sizeof_partition_entry = 128:
    host bind 0 gpt_overflow.img; part list host 0
    => prints phantom partition entries "5", "6" beyond the 128-byte buffer,
       then crashes:
       AddressSanitizer: SEGV on unknown address 0x000020401060
       #0 memcmp             lib/string.c:622
       #1 is_pte_valid       disk/part_efi.c:1231
       #2 part_print_efi     disk/part_efi.c:266
       (exit 134)

Suggested Fix:
Perform the multiplication in 64-bit / overflow-checked arithmetic (e.g.,
`check_mul_overflow` or `(u64)num * (u64)size`) and enforce a reasonable
upper bound on `num_partition_entries` and `sizeof_partition_entry`
(and check the same product in lib/efi_loader/efi_tcg2.c:1224).

========================================================================
3. [Medium] DHCPv6 IA-option parsing infinite loop (+ bounded OOB read)
   File: net/dhcpv6.c:266-295 (line 293)
========================================================================

Root Cause:
In dhcp6_parse_ia_options() (net/dhcpv6.c:266-295):
- Line 293 advances `ia_option_ptr += ntohs(ia_option_hdr->option_len);`
  omitting the 4-byte option header length (`sizeof(*ia_option_hdr)`).
- `ia_option_hdr` is assigned once at line 270 and never updated inside
  the loop.
- If an on-link DHCPv6 server/responder replies to an active SOLICIT with
  a matching IA_ID and an IA sub-option whose `option_len == 0`, the loop
  never advances and hangs indefinitely until watchdog reset.
- Additionally, the 16-byte IAADDR copy at line 279 does not verify that
  remaining IA option length >= 16 bytes.

Local Sandbox Verification (904d52b8):
A minimal sandbox test command invoking dhcp6_parse_ia_options() directly
with an IA option (option_len = 16) containing sub-option 0x1234 with
option_len = 0:
    timeout 5 ./u-boot -c dhcp6ia_loop_poc
    => dhcp6ia_loop_poc: entering dhcp6_parse_ia_options,
ia_option_len=16, sub_option_len=0
       TIMEOUT_RC=124 (hung until SIGTERM at 5s)

Suggested Fix:
Advance `ia_option_ptr` by `sizeof(*ia_option_hdr) + ntohs(option_len)`
(updating `ia_option_hdr` each iteration), validate remaining length
before reading each option header and IAADDR payload, and reject malformed
or zero-length options.

========================================================================

All reproduction scripts and full logs are available upon request. I am
happy to test patches or assist with coordination.

Best regards,
Vo Le Anh Tuan
Cybersecurity Student, Swinburne University of Technology
anhtuanpm3939@gmail.com
