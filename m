Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA254606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UsAaFqki;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPARS//K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A95C60BA5;
	Thu, 24 Dec 2026 15:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZrcIW8mAaXMh; Thu, 24 Dec 2026 15:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9452060B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124548;
	b=ZhpQDb7xKT6+dWJt6+LkSqGb7zWfZSpNL1bhDkUf9BDakKM/KykXQf5AaqvM+jBSVSFs
	 AKPpmBGJ+rudfbBn1LmB8xdZoCmNG/5OgWGhwj2u21o09venxrhlfF5rWicv9XooqxUPE
	 A8NAwrGVPl9OLT6Rs02Wo5o9OkA8F+H2k3GCltHalMYXgFTZrX4McxbjrZC0xpLoATzoK
	 6EyHRI7zDsdcWrHz3usgnpf06i/4wUUML6IDzklw1uzwa65LbOG+mX+9uo/W49Bog9v9k
	 O1MrZOIHGWL+kcRm8Mz9g98yXVIHimGVeqyUhjw2ZnzZfa6sD6XzaPPYMz5yd5JFMrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=J/wZaPmv5ej0GyLuwamwSLtoGYrUI75+R6bQwBG1wpI=;
	b=iM1mpXH0kGqWgQUICqt0JMh8NkVcy1UwrPBdugC30zaFYuQYv2hqOHBvUCHMXTJF5lE+
	 HCaPzxOxTdmpPNgXaFcem7mRHhjVDO1S102/95zNmjD+ehkNM4urfqfjewiJo2YK9t6LV
	 livrINZ9ra4kc7zpu2vfbwxlcfOXXxKlH+uCBOWs5vycBXNwXWDGZhkSrYhb2k9fxQkXy
	 F+YfuHSKJBM7WDBJ0DBfwIVJTi6QzLBvmW9bmCUnOuhgXE9GXWFHmoLhw/Maj82PYy993
	 GcvvzNzPyhGrVvDlHpfxrb/VuroOLTp4o0qrEYwa+pWDkthFMoEOFpf0oXzy7XJB+Mw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124548;
	bh=J/wZaPmv5ej0GyLuwamwSLtoGYrUI75+R6bQwBG1wpI=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UsAaFqkidZZguu+kRO3qCKjM0WEeeDOz2EPeE23XsyLN5suOBuNnBclnNcNE2yhak
	 QE+f4rxNtUrMXNuarkIbKhEqBuU6Cv7of4zZqZytXdrpPWwFGqyRxRUOaBuS9E6Myi
	 4AaSA9qKpUiupht8Z5x7BcOCh29F6Mwd6j2JmWIvbwBWpkHvG71cJzomAccLNznm9t
	 BBcfIlUvVWcbdA0+upBrdxKPLDPzmH0pjRsMbfjtMBfZ/dvSQJEjJmOdKbESFouvSX
	 jGvFT/7uItYyXhfC6MLI3u7G9M1jIfte/A6wA0mAOMPOQzWI6fpxbhut1tj1UMiAWn
	 jpcMN2wtjliHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9452060B6C;
	Thu, 24 Dec 2026 15:02:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 603306C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:56:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5206F40CC9
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Wac9jBGCSG8 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:56:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E436440CC2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=anhtuanpm3939@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iPARS//K
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E436440CC2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:56:20 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 2B1F4847DD; Thu, 24 Dec 2026 07:56:18 +0100 (CET)
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id E12288056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 07:56:10 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=anhtuanpm3939@gmail.com
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-95275a6db79so256568485a.0
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 22:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798095369; x=1798700169; darn=lists.denx.de;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J/wZaPmv5ej0GyLuwamwSLtoGYrUI75+R6bQwBG1wpI=;
 b=iPARS//KdXdnoGIjyriwMbC1az4nQdRN5NA2ekE5a2X0+G9OQ6RJ9LhtamJ9gSBYLe
 L1gMBqE8i6o4dgSm7dfAU8xuzK4PPz0c9ImgH/GCaLrxFtnuzjOaxSKizDhl43369cFg
 Y0e3VZOFKfxkzqA4JZB/Go71KIDmQbbfgH2s+wa0jmbGsK5i8SMQ5utNM0Dz9xA5FJLY
 Qi1BaFi+h/EcHkWBqEMTTE2DDsWDGQ+pgZeBjnnfhK/937m7ykz+TIl9I6mRKbBwBKXC
 SSS6FdEpro4wrRMxguZw5auBs6tWombakwOLcrNGjqv+C4x02FJNiTBSQk4GZq2IncXP
 uLHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798095369; x=1798700169;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=J/wZaPmv5ej0GyLuwamwSLtoGYrUI75+R6bQwBG1wpI=;
 b=fe+D2NKSrGXU4Ajsgwg7MnRkao14ah1ZWnCNXzClqck69lvaqpgxpBq0hUEpaVKPOh
 QctqnTOqUDPGs2D/bYNldXwc8E6cP7MLuoMT0KN+DVUQ6toRvM5LSMkG8B0C1GFTx2q0
 Xi8uw2nBFa9TNFtdHdOZaRHEYgMzLCUrhcM58tvnk4LBgmg9douBQ/MFy8KYOFSacivw
 VlHxKXIZJHGhpU1L3mOvFivmTlfybd4/hbM7sbqAqJcIVBkrjJT7CrBUUOeRk+pZlI/E
 4w8m9Vx3kOSaa+OsVV3XmzDDFqQsogQCojpgUuGwVYsBoaTENWCvI4aSHUKxFbAWd/9n
 2U7w==
X-Gm-Message-State: AB4q+uF98FbQHuzh33CvDC8a/+1Kn4X6h7KjJp8R17NsjwcvGfZ5tVKR
 nsuVcKZvgZ9JU2iq08SSEE6xBvHorcCdTYFGD4pPJOfc2phbLnHaCLU0Ya93rX3vq4HxvCIK8yl
 KEddrmFSfNvigLeZuS128iA/gXyFVZDcF7mmT
X-Gm-Gg: AZFdTZeeCZuun7bx1oX02AQdVUhiXSut/5gtNnD6pAPk+O7aNbnI57cIr2HX65tsslu
 RiEdVH+j6Ikt4o3aZDp2gdCfSyywpGwtE5ZapuQNRxEpsb4YO4s3fU3HbmxLzjxis49rSH0TVQU
 hVd48nR6QP5++ZSd2Ii0uOEZYdtSO7fsY1IFwi06z6dOat64LIn3FGhNT0NxgnBfmkLYgLc7oE6
 qXDOoc4xg/NlC/T1DD99ZP2E9os2+L80HH8VZfjdnoLD+ck96m9+LspvWQDbwjgxYYxEEo1TXCo
 ffo1s0EPDioR3LK2yKbZrH+PRkvAzE0947egW7P33SLlN0gQm2nkXMbkZpx9Z3Ov702GQ2ojC3P
 AulrThlTV9krFMYUVsjbv7tDmHpUfpvt/tcsP+METLo9U7n3ETiBHzOwCzEiRCeUwkZtLGYUKKx
 D5bRpkSsLDhDHVvYzzs27wWGajJyy7mNw3IcJBIM49Hbs+WBK9cuk8HSB4zC2OjUU13JAVTpEXl
 uliW16Jbmfoj3oGLWCZhJCsD++/dw2pTddG0AtV57OALfHqzZZ9EpOvjIiza/aTgU1uBKWmgzCe
 8Tqq2A7E+q7gn9GzSeTaiNiowirZRe89xXfxzzF/Eg==
X-Received: by 2002:a05:620a:28c7:b0:949:6a66:66dd with SMTP id
 af79cd13be357-9562c2ecc39mr1543144885a.21.1798095369462; Wed, 23 Dec 2026
 22:56:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 01:56:08 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?VHXhuqVuIFbDtSBMw6ogQW5o?= <anhtuanpm3939@gmail.com>
Date: Thu, 24 Dec 2026 01:56:08 -0500
X-Gm-Features: Aa3M54qh1o3cHWkjbibWK_mD5C34trxlUdn2dWUFZhsjYScBkm4qNHb6ZTdheeE
Message-ID: <CAF8p9v-u6gUuFB5mY4xXWtEs_hkTvpW1O4ctV_=hq3101D0t8w@mail.gmail.com>
Subject: [Security] Four additional verified bugs in EFI HTTP, JFFS2, ZFS, and
 EFI Capsule (U-Boot 2027.01-rc5)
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

Following up on my earlier report, here are four additional verified
memory-safety / integer-underflow bugs in Das U-Boot (tested on master
commit 904d52b8 / 2027.01-rc5, Sandbox build with CONFIG_ASAN=y). Each
entry includes root-cause analysis, exact Sandbox/ASan reproduction
output, honest scope caveats, and a suggested fix.

Researcher: Vo Le Anh Tuan (Swinburne University of Technology)
Contact:    anhtuanpm3939@gmail.com

========================================================================
1. [High] EFI HTTP URL utf16->utf8 unit-confusion stack buffer overflow
   Files: lib/efi_loader/efi_http.c:220-244, lib/charset.c:299-313
========================================================================

Root Cause:
In efi_http_request() (lib/efi_loader/efi_http.c:220, 243):
    u8 url_8[1024];
    ...
    utf16_utf8_strncpy((char **)&tmp, url_16, 1024);

utf16_utf8_strncpy(dst, src, count) (lib/charset.c:299-313) treats
`count` as the number of INPUT UTF-16 code points, NOT an output byte
budget. Each BMP code point >= U+0800 expands to 3 UTF-8 bytes via
utf8_put(), so 1024 code points write up to ~3072 bytes (+ NUL) into the
1024-byte stack buffer `url_8` (even 1024 ASCII chars cause an off-by-one
NUL write at url_8[1024]).

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y):
A sandbox-only command invoking efi_http_request() directly with a URL
of 1,024 U+0800 code points triggers ASan immediately:
    ERROR: AddressSanitizer: stack-buffer-overflow ... WRITE of size 1
    #0 utf8_put              lib/charset.c:165
    #1 utf16_utf8_strncpy    lib/charset.c:309
    #2 efi_http_request      lib/efi_loader/efi_http.c:244
    [64, 1088) 'url_8' (line 221) <== Memory access at offset 1088
overflows this variable
    (exit 134)

Caveat: Direct call to efi_http_request() in a sandbox test command
rather than an end-to-end UEFI HTTP network boot.

Suggested Fix:
Compute the required UTF-8 byte length via utf16_utf8_strnlen() and
heap-allocate (matching lib/efi_loader/efi_file.c:200) or bound the copy
by sizeof(url_8) - 1 output bytes.

========================================================================
2. [High] JFFS2 symlink stack buffer overflow
   File: fs/jffs2/jffs2_1pass.c:1080-1129 (jffs2_1pass_resolve_inode)
========================================================================

Root Cause:
In jffs2_1pass_resolve_inode():
    char tmp[256];                                  // line 1080
    ...
    strncpy(tmp, (char *)src, jNode->dsize);        // line 1128
    tmp[jNode->dsize] = '\0';                       // line 1129

`jNode->dsize` is an attacker-controlled on-disk u32 field of a raw
JFFS2 symlink inode and is never checked against `sizeof(tmp)` (256),
causing a linear stack overflow plus an out-of-bounds NUL write.

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y):
A sandbox-only command calling jffs2_1pass_resolve_inode() with a
synthetic b_lists containing a DT_LNK dirent and raw inode with
dsize = 512 triggers ASan:
    ERROR: AddressSanitizer: stack-buffer-overflow ... WRITE of size 1
    #0 strncpy                    lib/string.c:101
    #1 jffs2_1pass_resolve_inode  fs/jffs2/jffs2_1pass.c:1129
    [32, 288) 'tmp' (line 1081) <== Memory access at offset 288
overflows this variable
    (exit 134)

Caveat: Direct-call harness (not a full JFFS2 disk image); FS_JFFS2 /
CMD_JFFS2 normally carry `depends on !64BIT` in Kconfig, which was
temporarily relaxed locally to build on x86_64 sandbox.

Suggested Fix:
Reject `jNode->dsize >= sizeof(tmp)` before strncpy().

========================================================================
3. [High] ZFS uncompressed block psize > lsize heap overflow
   File: fs/zfs/zfs.c:525, 552-590 (zio_read / zio_read_data)
========================================================================

Root Cause:
In zio_read() (fs/zfs/zfs.c:552), `lsize` and `psize` are decoded from
two independent 16-bit fields of on-disk `blk_prop`. On the uncompressed
branch (`comp == ZIO_COMPRESS_OFF`), line 587 allocates
`compbuf = *buf = malloc(lsize);`, and then zio_read_data() ->
zfs_devread(sector, 0, psize, buf) (line 525) reads `psize` bytes into
the `lsize`-byte buffer with no `psize <= lsize` check (checksum
verification at line 532 runs only after the read). This is distinct
from CVE-2025-70290 (the compressed branch allocates `psize` and `lsize`
consistently).

Local Sandbox Verification (904d52b8):
A sandbox command invoking zio_read() with blk_prop setting lsize = 512,
psize = 65536, compression = 2 (OFF), checksum = 2 (OFF):
    zfs_psize_poc: calling zio_read lsize=512 psize=65536 comp=2 (OFF)
    zfs_psize_poc: zio_read err=0 out=... size=512
    zfs_psize_poc: freeing output buffer
    common/dlmalloc.c:816: do_check_inuse_chunk: Assertion `inuse(p)' failed.
    (exit 1)

Caveat: Direct zio_read() harness (not a full ZFS pool image); because
U-Boot Sandbox uses dlmalloc rather than ASan's allocator, heap
corruption manifests as dlmalloc's chunk assertion failure.

Suggested Fix:
On the uncompressed path in zio_read(), reject `psize > lsize` (e.g.,
return ZFS_ERR_BAD_FS) before calling zio_read_data().

========================================================================
4. [High] EFI FMP capsule efi_remove_auth_hdr() dwLength integer underflow
   File: lib/efi_loader/efi_capsule.c:263-284 (line 278)
========================================================================

Root Cause:
In efi_remove_auth_hdr() (lib/efi_loader/efi_capsule.c:263-284), only
lower-bound checks exist (`*image_size < sizeof(*auth_hdr)` and
`dwLength <= offsetof(win_certificate_uefi_guid, cert_data)`). There is
no upper-bound check verifying `dwLength + sizeof(monotonic_count) <=
*image_size`. Line 278 computes:
    *image_size = *image_size - auth_hdr->auth_info.hdr.dwLength
                  - sizeof(auth_hdr->monotonic_count);
which underflows unsigned `efi_uintn_t` to near 2^64 while advancing
`*image` past the buffer.

Local Sandbox Verification (904d52b8):
Direct call to efi_remove_auth_hdr() with image_size = 256, dwLength = 512:
    before image_size=256 dwLength=512
    ret=0 after image_size=18446744073709551352   // 2^64 - 264

Caveat: Direct helper-call verification on a build with
EFI_CAPSULE_AUTHENTICATE=y; end-to-end capsule disk-update reachability
was not executed in this run.

Suggested Fix:
Check `dwLength > *image_size - sizeof(auth_hdr->monotonic_count)` (with
overflow-safe subtraction) and return EFI_SECURITY_VIOLATION /
EFI_INVALID_PARAMETER before adjusting `*image` and `*image_size`.

========================================================================

Full logs and harness details are available upon request. Happy to test
patches or assist with coordination.

Best regards,
Vo Le Anh Tuan
Cybersecurity Student, Swinburne University of Technology
anhtuanpm3939@gmail.com
