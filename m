Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18F9606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xFsrcf0b;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=fz5xyL/7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCA4A822DD;
	Thu, 17 Dec 2026 14:55:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06TgCRh948AZ; Thu, 17 Dec 2026 14:55:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 998A5822D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519321;
	b=fXFyt2K2eFxn8G7UVO24UqrU2mvEbITzRbklbIdstI6uCIl0aD8/xchie6EDKOsIPEKg
	 XHgyfOqoNvZ1r9r0UJ7RiGsyn2RYwbRDXzf6RLIvq5E9uQyoUYcnbPBxupK09d/qIx31P
	 GuPZwz63ISsAadJkIXPbxWxxBFM7YDTjftP7Op06OoPEy3OQNHN1g469SA/kezoq5eJTA
	 Aa401729oRikeRYuNPpGj56lmwtfklf9YWuYmlwVY2zgVySPrwOzd8W8CgMeltl1l9z3+
	 f3SxPDBq4yKXwaln2rxuiAbtlZRj9CB2bsjhwaPm7WIaR7POFUZTFbLemVR2E236xTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EQjhaWHL71h2MMhrRyTWt8nxjsbCVtbbJbu0SnAHvJI=;
	b=NUMDY7gHTbqmJw9yWMZDn21MGadwo67c7k2cPaUsXTuCIbM2I4wElzbZMbdbKZR3AU0C
	 Q5DKpL+ZJrlt7Ee6QLOJjFECoDBZVbSOMqdDbGoUeSaarB2uVRIz5ywwDT+1WC8Y4VB6n
	 gJpDPEibK2dXYivc9KlS3dJdoCPdz2ktiKGIEStXVTSWsHrDw1XRNK1Fz5xbC//pQ8GZG
	 r/NGpneuU9v9DmXjKLKCa6C6ONeu/yIqiY38C3dGDM3WAxJn83zcgEINdoNgoTe6CQhEw
	 Q9YZ0tEVFZ0QIzpP3Eji8Z1hYP241N54wXMG8wfGNiUZjoM5WrWb38AJrFwSxEWcCgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519321;
	bh=EQjhaWHL71h2MMhrRyTWt8nxjsbCVtbbJbu0SnAHvJI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xFsrcf0bX9duUPaIeV6Tb3dlZ3kgY4OWKjyqhRFCeb6VNmO79lFsRCNo6TELEzHqj
	 oRcm5P0EDstIXBHbAF8ItCBlQbBCQy8D8nEDrzHZZwPS4+S+2RCUXwPrvdH6E3iqR6
	 ZMR0QjEnmegR+6q5Q+z7TTNrZEiSmtA7JyPm4l5KDEwtNIdPKoHKkS50dlgE2CSjdH
	 nNv2JUYX1+IAqAt9kBk9KBTKFU0N7NHznCa4BxZHpFYuU95a60r950GQKb1DpigwvS
	 LrHD8tEDklvi6uoOPzgDu1fd7kUv7Ff9mPRbbkdjtZF/rmUEI4yYkx0mxiJwh/TANL
	 bqHBnrmX7qpAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 998A5822D0;
	Thu, 17 Dec 2026 14:55:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 97499111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7E29460F2C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NL_G5e3d3QAr for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA2BB60F2D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=fz5xyL/7
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA2BB60F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:44 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518384;
 bh=EQjhaWHL71h2MMhrRyTWt8nxjsbCVtbbJbu0SnAHvJI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=fz5xyL/7/KMjlhXxu+UG6N3Tea4MH0iGeI2MwRbYXl+zWuGyQtuuP+ZYMb9Ag81pk
 OqxjmEWT8HHuZKxI6h73lJWXNEwPx+3qVRcH+qqS2G0LEUTJb+0vVx21efm4VuRACS
 mxVmHSKhLEm7/vpUK+bM99kmmyc2RX3joHQ8r2E8=
Date: Thu, 17 Dec 2026 15:05:48 +0100
Subject: [PATCH v2 6/6] test: Check FFS allocation and writes past EOF
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bsd-ffs-v2-6-f215daf35391@netbsd.org>
References: <20261217-bsd-ffs-v2-0-f215daf35391@netbsd.org>
In-Reply-To: <20261217-bsd-ffs-v2-0-f215daf35391@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:55:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Readback alone can miss accounting errors. Check the allocation
maps after growing files and directories and verify that pending
SUJ cleanup prevents writes. Enable write tests in sandbox.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v2:
- Move the write tests to test_fs/ and use the shared image helper.
---
 configs/sandbox_defconfig         |   1 +
 test/py/tests/test_fs/test_ffs.py | 574 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 574 insertions(+), 1 deletion(-)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 1b88c89d4b5..c963d514ba5 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -401,6 +401,7 @@ CONFIG_WDT_FTWDT010=y
 CONFIG_FS_CBFS=y
 CONFIG_FS_EXFAT=y
 CONFIG_FS_CRAMFS=y
+CONFIG_FS_FFS_WRITE=y
 CONFIG_ADDR_MAP=y
 CONFIG_PANIC_HANG=y
 CONFIG_PMBUS=y
diff --git a/test/py/tests/test_fs/test_ffs.py b/test/py/tests/test_fs/test_ffs.py
index 04e01a48115..cece6172936 100644
--- a/test/py/tests/test_fs/test_ffs.py
+++ b/test/py/tests/test_fs/test_ffs.py
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0+
 # Copyright 2026 Behzat Erte <berte@netbsd.org>
 
-"""Read NetBSD FFS images via U-Boot's generic and FFS-specific commands."""
+"""Exercise BSD FFS images via U-Boot's generic and FFS-specific commands."""
 
 import hashlib
 import shutil
@@ -19,6 +19,233 @@ pytestmark = [
 ]
 
 
+def check_ffs(path, offset=0):
+    """Return a list of inconsistencies of the FFS volume at offset in path."""
+    with open(path, 'rb') as stream:
+        stream.seek(offset)
+        disk = stream.read()
+    for location in (65536, 8192, 0, 262144):
+        for order in '<>':
+            magic = struct.unpack_from(order + 'I', disk, location + 1372)[0]
+            if magic in (0x19540119, 0x19012038) or \
+                    magic == 0x011954 and location != 65536:
+                break
+        else:
+            continue
+        break
+    else:
+        return ['no superblock']
+    v2 = magic != 0x011954
+
+    def u16(at):
+        return struct.unpack_from(order + 'H', disk, at)[0]
+
+    def u32(at):
+        return struct.unpack_from(order + 'I', disk, at)[0]
+
+    def i32(at):
+        return struct.unpack_from(order + 'i', disk, at)[0]
+
+    def u64(at):
+        return struct.unpack_from(order + 'Q', disk, at)[0]
+
+    sb = location
+    sblkno, cblkno = u32(sb + 8), u32(sb + 12)
+    iblkno, dblkno = u32(sb + 16), u32(sb + 20)
+    ncg, bsize, fsize, frag = u32(sb + 44), u32(sb + 48), u32(sb + 52), u32(sb + 56)
+    cssize, ipg, fpg = u32(sb + 156), u32(sb + 184), u32(sb + 188)
+    contig = i32(sb + 1316)
+    maxsymlink = i32(sb + 1320)
+    csaddr = u64(sb + 1096)
+    isize, psize = (256, 8) if v2 else (128, 4)
+    nindir = bsize // psize
+    errors = []
+    if disk[sb + 209] != 1:
+        errors.append('superblock not clean')
+    used = bytearray(ncg * fpg)
+
+    def mark(start, count, owner):
+        for f in range(start, start + count):
+            if f >= len(used):
+                errors.append(f'{owner}: fragment {f} out of range')
+                return
+            if used[f]:
+                errors.append(f'{owner}: fragment {f} allocated twice')
+            used[f] = 1
+
+    for c in range(ncg):
+        # Space before the backup superblock holds data in all but cg 0.
+        low = sblkno if c else 0
+        mark(c * fpg + low, dblkno - low, f'cg {c} metadata')
+    mark(csaddr, -(-cssize // fsize), 'summary')
+
+    def ptr(raw, i):
+        return struct.unpack_from(order + ('Q' if v2 else 'I'), raw, i * psize)[0]
+
+    inode_used = [0] * ncg
+    for c in range(ncg):
+        for n in range(ipg):
+            number = c * ipg + n
+            at = (c * fpg + iblkno + (n // (bsize // isize)) * frag) * fsize + \
+                (n % (bsize // isize)) * isize
+            raw = disk[at:at + isize]
+            mode = struct.unpack_from(order + 'H', raw, 0)[0]
+            if not mode:
+                continue
+            inode_used[c] += 1
+            size = struct.unpack_from(order + 'Q', raw, 16 if v2 else 8)[0]
+            blocks = struct.unpack_from(order + ('Q' if v2 else 'I'), raw, 24 if v2 else 104)[0]
+            pointers = raw[112:112 + 15 * 8] if v2 else raw[40:40 + 15 * 4]
+            if (mode & 0o170000) == 0o120000 and size < maxsymlink and not blocks:
+                continue
+            owner = f'inode {number}'
+            count = 0
+            last = (size - 1) // bsize if size else -1
+            for lbn in range(min(12, last + 1)):
+                p = ptr(pointers, lbn)
+                if not p:
+                    continue
+                n = frag if lbn < last else -(-(size - lbn * bsize) // fsize)
+                if p % frag + n > frag:
+                    errors.append(f'{owner}: block {lbn} crosses a block')
+                mark(p, n, owner)
+                count += n
+            for p in range(12, 15):
+                count += _walk(ptr(pointers, p), p - 12, owner, mark, ptr,
+                                  disk, fsize, bsize, frag, nindir, errors)
+            for lbn in range(last + 1, 12):
+                if ptr(pointers, lbn):
+                    errors.append(f'{owner}: block {lbn} past end of file')
+            if blocks != count * (fsize // 512):
+                errors.append(f'{owner}: di_blocks {blocks} != {count * (fsize // 512)}')
+
+    totals = [0, 0, 0]
+    for c in range(ncg):
+        cg = (c * fpg + cblkno) * fsize
+        if u32(cg + 4) != 0x090255 or u32(cg + 12) != c:
+            errors.append(f'cg {c}: bad header')
+            continue
+        ndblk = u32(cg + 20)
+        freeoff, iusedoff = u32(cg + 96), u32(cg + 92)
+        nbfree = nffree = 0
+        frsum = [0] * 8
+        free_blocks = []
+        for base in range(0, ndblk, frag):
+            bits = [not used[c * fpg + base + i] if base + i < ndblk else False
+                    for i in range(frag)]
+            for i, bit in enumerate(bits):
+                if base + i < ndblk and bool(disk[cg + freeoff + (base + i) // 8] &
+                                             (1 << ((base + i) % 8))) != bit:
+                    errors.append(f'cg {c}: free map bit {base + i} is {not bit}, '
+                                  f'expected {bit}')
+            if all(bits):
+                nbfree += 1
+                free_blocks.append(True)
+                continue
+            if base + frag <= ndblk:
+                free_blocks.append(False)
+            run = 0
+            for bit in bits + [False]:
+                if bit:
+                    run += 1
+                    continue
+                if run:
+                    frsum[run] += 1
+                    nffree += run
+                run = 0
+        for i in range(1, 8):
+            if i < frag and i32(cg + 52 + i * 4) != frsum[i]:
+                errors.append(f'cg {c}: frsum[{i}] {i32(cg + 52 + i * 4)} != {frsum[i]}')
+        ninodes = ipg - sum(bin(b).count('1') for b in disk[cg + iusedoff:cg + iusedoff + ipg // 8])
+        cs = (u32(cg + 28), u32(cg + 32), u32(cg + 36))
+        if cs != (nbfree, ninodes, nffree):
+            errors.append(f'cg {c}: csum (nbfree, nifree, nffree) {cs} != '
+                          f'{(nbfree, ninodes, nffree)}')
+        if disk[csaddr * fsize + c * 16 + 4:csaddr * fsize + c * 16 + 16] != \
+                disk[cg + 28:cg + 40]:
+            errors.append(f'cg {c}: summary area differs from cylinder group')
+        for n in range(ipg if not v2 else u32(cg + 120)):
+            bit = bool(disk[cg + iusedoff + n // 8] & (1 << (n % 8)))
+            at = (c * fpg + iblkno + (n // (bsize // isize)) * frag) * fsize + \
+                (n % (bsize // isize)) * isize
+            mode = u16(at)
+            if bit != bool(mode) and c * ipg + n > 2:
+                errors.append(f'cg {c}: inode map bit {n} is {bit}')
+        if contig > 0:
+            sumoff, mapoff = u32(cg + 104), u32(cg + 108)
+            nclusters = u32(cg + 112)
+            sums = [0] * (contig + 1)
+            run = 0
+            for b in range(nclusters):
+                bit = bool(disk[cg + mapoff + b // 8] & (1 << (b % 8)))
+                if bit != free_blocks[b]:
+                    errors.append(f'cg {c}: cluster bit {b} is {bit}')
+                if free_blocks[b]:
+                    run += 1
+                    continue
+                if run:
+                    sums[min(run, contig)] += 1
+                run = 0
+            if run:
+                sums[min(run, contig)] += 1
+            for i in range(1, contig + 1):
+                if i32(cg + sumoff + i * 4) != sums[i]:
+                    errors.append(f'cg {c}: cluster sum[{i}] {i32(cg + sumoff + i * 4)} '
+                                  f'!= {sums[i]}')
+        totals[0] += nbfree
+        totals[1] += ninodes
+        totals[2] += nffree
+    stored = (u64(sb + 1016), u64(sb + 1024), u64(sb + 1032))
+    if stored != tuple(totals):
+        errors.append(f'superblock totals {stored} != {tuple(totals)}')
+    if not v2 and (u32(sb + 196), u32(sb + 200), u32(sb + 204)) != tuple(totals):
+        errors.append('UFS1 old summary totals differ')
+    return errors
+
+
+def _walk(p, level, owner, mark, ptr, disk, fsize, bsize, frag, nindir, errors):
+    """Mark an indirect tree; return the number of fragments it holds."""
+    if not p:
+        return 0
+    if p % frag:
+        errors.append(f'{owner}: unaligned indirect block {p}')
+    mark(p, frag, owner)
+    count = frag
+    raw = disk[p * fsize:p * fsize + bsize]
+    for i in range(nindir):
+        child = ptr(raw, i)
+        if not child:
+            continue
+        if level:
+            count += _walk(child, level - 1, owner, mark, ptr, disk, fsize,
+                          bsize, frag, nindir, errors)
+        else:
+            mark(child, frag, owner)
+            count += frag
+    return count
+
+
+def _error_keys(image):
+    """check_ffs() results without the values, to compare two states."""
+    return {error.split(' != ')[0].rsplit(' ', 1)[0] if ' != ' in error else error
+            for error in check_ffs(image)}
+
+
+_BASELINE = {}
+
+
+def make_ffs(tmp_path, source, version, endian='little', free_files=16):
+    image = mk_ffs(tmp_path, source, version, endian, free_files)
+    # Some makefs ports write fields in the wrong byte order; writes must not
+    # add to what was inconsistent before.
+    _BASELINE[image] = _error_keys(image)
+    return image
+
+
+def assert_consistent(image):
+    assert _error_keys(image) <= _BASELINE[image], check_ffs(image)
+
+
 @pytest.mark.parametrize('version', [1, 2])
 @pytest.mark.parametrize('endian', ['little', 'big'])
 def test_ffs_read(ubman, tmp_path, version, endian):
@@ -77,3 +304,348 @@ def test_ffs_read(ubman, tmp_path, version, endian):
     ])
     assert 'INVALID' in outputs[1]
     assert 'UNEXPECTED' not in outputs[1]
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+@pytest.mark.parametrize('endian', ['little', 'big'])
+def test_ffs_overwrite(ubman, tmp_path, version, endian):
+    source = tmp_path / 'source'
+    source.mkdir()
+    data = hashlib.shake_256(b'FFS overwrite test').digest(64 * 1024 + 17)
+    (source / 'data').write_bytes(data)
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    offset = 12 * 4096 - 13
+    count = 1025
+    output = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a {count:x}',
+        f'ffswrite host 0:0 {addr} /data {count:x} {offset:x}',
+        f'if ffswrite host 0:0 {addr} /data 1 7fffffffffffff00; then echo BAD; '
+        'else echo RANGE_REJECTED; fi',
+        f'if ffswrite host 0:0 {addr} /no-directory/missing 1; then echo BAD; '
+        'else echo MISSING_REJECTED; fi',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(data):x}',
+    ])
+    expected = data[:offset] + b'Z' * count + data[offset + count:]
+    assert f'{count} bytes written' in output[2]
+    assert 'RANGE_REJECTED' in output[3]
+    assert 'MISSING_REJECTED' in output[4]
+    assert hashlib.sha256(expected).hexdigest() in output[6]
+
+    gap = 600
+    output = ubman.run_command_list([
+        f'mw.b {addr} 61 12',
+        f'ffswrite host 0:0 {addr} /data 12 {len(data) + gap:x}',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(data) + gap + 0x12:x}',
+    ])
+    assert '18 bytes written' in output[1]
+    extended = expected + bytes(gap) + b'a' * 0x12
+    assert hashlib.sha256(extended).hexdigest() in output[3]
+    assert_consistent(image)
+
+    with image.open('r+b') as out:
+        for location in (65536, 8192) if version == 2 else (8192,):
+            out.seek(location + 1372)
+            magic = int.from_bytes(out.read(4), endian)
+            if magic == (0x19540119 if version == 2 else 0x011954):
+                out.seek(location + 209)
+                out.write(bytes(1))
+                break
+        else:
+            pytest.fail('Unable to find the test image superblock')
+    output = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'if ffswrite host 0:0 {addr} /data 1; then echo BAD; '
+        'else echo DIRTY_REJECTED; fi',
+        f'ffsload host 0:0 {addr} /data',
+        f'hash sha256 {addr} {len(extended):x}',
+    ])
+    assert 'DIRTY_REJECTED' in output[1]
+    assert hashlib.sha256(extended).hexdigest() in output[3]
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('endian', ['little', 'big'])
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_allocate(ubman, tmp_path, endian, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'full').write_bytes(bytes(4096))
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    outputs = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a e201',
+        f'ffswrite host 0:0 {addr} /full 1000 1000',
+        f'ffswrite host 0:0 {addr} /created e201',
+        f'ffsload host 0:0 {addr} /full',
+        f'hash sha256 {addr} 2000',
+        f'ffsload host 0:0 {addr} /created',
+        f'hash sha256 {addr} e201',
+        f'ffswrite host 0:0 {addr} /empty 0',
+        'ffssize host 0:0 /empty',
+        'printenv filesize',
+    ])
+    assert '4096 bytes written' in outputs[2]
+    assert '57857 bytes written' in outputs[3]
+    assert hashlib.sha256(bytes(4096) + b'Z' * 4096).hexdigest() in outputs[5]
+    assert hashlib.sha256(b'Z' * 57857).hexdigest() in outputs[7]
+    assert '0 bytes written' in outputs[8]
+    assert 'filesize=0' in outputs[10]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_allocate_double_indirect(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    block_size = 4096
+    fanout = block_size // (4 if version == 1 else 8)
+    size = (12 + fanout) * block_size
+    (source / 'tail').write_bytes(bytes(size))
+    image = make_ffs(tmp_path, source, version)
+
+    addr = '1000000'
+    outputs = ubman.run_command_list([
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a 1201',
+        f'ffswrite host 0:0 {addr} /tail 1201 {size:x}',
+        f'ffsload host 0:0 {addr} /tail 1201 {size:x}',
+        f'hash sha256 {addr} 1201',
+    ])
+    assert '4609 bytes written' in outputs[2]
+    assert hashlib.sha256(b'Z' * 4609).hexdigest() in outputs[4]
+    assert_consistent(image)
+
+
+def _run(ubman, commands):
+    outputs = ubman.run_command_list(commands)
+    for command, output in zip(commands, outputs):
+        assert 'Unable to write' not in output, (command, output)
+        assert 'Error' not in output, (command, output)
+    return outputs
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('endian', ['little', 'big'])
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_grow_tail(ubman, tmp_path, endian, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    small = hashlib.shake_256(b'small').digest(1000)
+    five = hashlib.shake_256(b'five').digest(5000)
+    (source / 'a-small').write_bytes(small)
+    (source / 'b-neighbour').write_bytes(bytes(1000))
+    (source / 'c-five').write_bytes(five)
+    image = make_ffs(tmp_path, source, version, endian)
+
+    addr = '1000000'
+    hole = 20000
+    _run(ubman, [
+        f'host bind 0 {image}',
+        f'mw.b {addr} 61 1000',
+        f'ffswrite host 0:0 {addr} /a-small 1 {len(small):x}',
+        f'ffswrite host 0:0 {addr} /a-small 258 {len(small) + 1:x}',
+        # The final 904-byte fragment run becomes a whole block.
+        f'ffswrite host 0:0 {addr} /c-five f00 {len(five):x}',
+        # Blocks 1 to 3 stay holes; block 0 must become whole.
+        f'mw.b {addr} 62 100',
+        f'ffswrite host 0:0 {addr} /a-small 100 {hole:x}',
+        f'mw.b {addr} 63 10',
+        f'ffswrite host 0:0 {addr} /a-small 10 {2 * 4096 + 7:x}',
+    ])
+    grown = small + b'a' * (1 + 0x258)
+    expected = bytearray(grown + bytes(hole - len(grown)) + b'b' * 0x100)
+    expected[2 * 4096 + 7:2 * 4096 + 7 + 0x10] = b'c' * 0x10
+    five_grown = five + b'a' * 0xf00
+    outputs = _run(ubman, [
+        'ffssize host 0:0 /a-small',
+        'printenv filesize',
+        f'ffsload host 0:0 {addr} /a-small',
+        f'hash sha256 {addr} {len(expected):x}',
+        f'ffsload host 0:0 {addr} /c-five',
+        f'hash sha256 {addr} {len(five_grown):x}',
+        f'ffsload host 0:0 {addr} /b-neighbour',
+        f'hash sha256 {addr} {1000:x}',
+    ])
+    assert f'filesize={len(expected):x}' in outputs[1]
+    assert hashlib.sha256(expected).hexdigest() in outputs[3]
+    assert hashlib.sha256(five_grown).hexdigest() in outputs[5]
+    assert hashlib.sha256(bytes(1000)).hexdigest() in outputs[7]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_grow_directory(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    (source / 'sub').mkdir(parents=True)
+    image = make_ffs(tmp_path, source, version, free_files=300)
+
+    names = [f'/file-{n:03}' for n in range(220)]
+    names += [f'/sub/entry-{n:02}' for n in range(30)]
+    addr = '1000000'
+    commands = [f'host bind 0 {image}', f'mw.b {addr} 5a 1']
+    for start in range(0, len(names), 25):
+        group = ' '.join(names[start:start + 25])
+        commands.append(f'for f in {group}; do '
+                        f'ffswrite host 0:0 {addr} $f 1 || echo FAILED $f; done')
+    commands += ['ffsls host 0:0 /', 'ffsls host 0:0 /sub',
+                 f'ffsload host 0:0 {addr} /file-219', 'ffssize host 0:0 /sub/entry-29',
+                 'printenv filesize']
+    outputs = _run(ubman, commands)
+    assert not any('FAILED' in output for output in outputs)
+    assert '220 file(s)' in outputs[-5] or 'file-219' in outputs[-5]
+    for name in names:
+        listing = outputs[-5] if name.count('/') == 1 else outputs[-4]
+        assert name.rsplit('/', 1)[1] in listing
+    assert '1 bytes read' in outputs[-3]
+    assert 'filesize=1' in outputs[-1]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_triple_indirect(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'sparse').write_bytes(b'head')
+    image = make_ffs(tmp_path, source, version)
+
+    fanout = 4096 // (4 if version == 1 else 8)
+    start = (12 + fanout + fanout * fanout) * 4096 + 4000
+    data = hashlib.shake_256(b'triple').digest(4096 + 200)
+    data_file = tmp_path / 'data'
+    data_file.write_bytes(data)
+    addr = '1000000'
+    outputs = _run(ubman, [
+        f'host bind 0 {image}',
+        f'host load hostfs - {addr} {data_file}',
+        f'ffswrite host 0:0 {addr} /sparse {len(data):x} {start:x}',
+        'ffssize host 0:0 /sparse',
+        'printenv filesize',
+        f'ffsload host 0:0 {addr} /sparse {len(data):x} {start:x}',
+        f'hash sha256 {addr} {len(data):x}',
+        f'ffsload host 0:0 {addr} /sparse 2000 {start - 0x1000:x}',
+        f'hash sha256 {addr} 2000',
+        f'ffsload host 0:0 {addr} /sparse 4 0',
+        f'hash sha256 {addr} 4',
+    ])
+    assert f'{len(data)} bytes written' in outputs[2]
+    assert f'filesize={start + len(data):x}' in outputs[4]
+    assert hashlib.sha256(data).hexdigest() in outputs[6]
+    expected = bytes(0x1000) + data[:0x1000]
+    assert hashlib.sha256(expected).hexdigest() in outputs[8]
+    assert hashlib.sha256(b'head').hexdigest() in outputs[10]
+    assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+def test_ffs_journaled_flags(ubman, tmp_path):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'file').write_bytes(b'x' * 100)
+    image = make_ffs(tmp_path, source, 2)
+    raw = image.read_bytes()
+    sb = next(at for at in (65536, 8192)
+              if raw[at + 1372:at + 1376] == (0x19540119).to_bytes(4, 'little'))
+    with image.open('r+b') as out:
+        # FS_DOSOFTDEP | FS_SUJ | FS_METACKHASH without check-hashes
+        out.seek(sb + 1312)
+        out.write((0x20a).to_bytes(4, 'little'))
+        out.seek(sb + 1208)
+        out.write((1000).to_bytes(8, 'little'))
+    clean = image.read_bytes()
+
+    addr = '1000000'
+    _run(ubman, [
+        f'host bind 0 {image}',
+        f'mw.b {addr} 5a 2000',
+        f'ffswrite host 0:0 {addr} /file 2000 64',
+        f'ffswrite host 0:0 {addr} /new 2000',
+    ])
+    raw = image.read_bytes()
+    assert int.from_bytes(raw[sb + 1312:sb + 1316], 'little') == 0x20a
+    assert raw[sb + 209] == 1
+    mtime = int.from_bytes(raw[sb + 1208:sb + 1216], 'little')
+    assert mtime > 1000
+    assert_consistent(image)
+
+    for field, size in ((1216, 4), (864, 8)):
+        damaged = bytearray(clean)
+        damaged[sb + field:sb + field + size] = (1).to_bytes(size, 'little')
+        image.write_bytes(damaged)
+        outputs = ubman.run_command_list([
+            f'host bind 0 {image}',
+            f'if ffswrite host 0:0 {addr} /file 1 64; then echo BAD; '
+            'else echo PENDING_REJECTED; fi',
+        ])
+        assert 'PENDING_REJECTED' in outputs[1]
+        assert image.read_bytes() == damaged
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+@pytest.mark.buildconfigspec('cmd_memory')
+@pytest.mark.parametrize('version', [1, 2])
+def test_ffs_unallocated_tail(ubman, tmp_path, version):
+    source = tmp_path / 'source'
+    source.mkdir()
+    (source / 'hole').touch()
+    image = make_ffs(tmp_path, source, version)
+    raw = bytearray(image.read_bytes())
+    magic = 0x11954 if version == 1 else 0x19540119
+    sb = next(at for at in (8192, 65536)
+              if struct.unpack_from('<I', raw, at + 1372)[0] == magic)
+    first = struct.unpack_from('<I', raw, sb + 16)[0] * 512
+    stride, size_off = (128, 8) if version == 1 else (256, 16)
+    ipg = struct.unpack_from('<I', raw, sb + 184)[0]
+    inode, = [at for at in range(first, first + ipg * stride, stride)
+              if struct.unpack_from('<H', raw, at)[0] & 0xf000 == 0x8000]
+    struct.pack_into('<Q', raw, inode + size_off, 1000)
+    for offset in (0, 1000, 4096):
+        image.write_bytes(raw)
+        expected = bytearray(max(1000, offset + 1))
+        expected[offset] = 0x5a
+        outputs = _run(ubman, [
+            f'host bind 0 {image}',
+            'mw.b 1000000 5a 1',
+            f'ffswrite host 0:0 1000000 /hole 1 {offset:x}',
+            'ffsload host 0:0 1000000 /hole',
+            f'hash sha256 1000000 {len(expected):x}',
+        ])
+        assert hashlib.sha256(expected).hexdigest() in outputs[-1]
+        assert_consistent(image)
+
+
+@pytest.mark.buildconfigspec('fs_ffs_write')
+def test_ffs_reject_before_create(ubman, tmp_path):
+    """Invalid zero-length writes and ambiguous quota2 must leave no changes."""
+    source = tmp_path / 'source'
+    source.mkdir()
+    image = make_ffs(tmp_path, source, 2)
+    raw = bytearray(image.read_bytes())
+    sb = next(at for at in (8192, 65536)
+              if struct.unpack_from('<I', raw, at + 1372)[0] == 0x19540119)
+    for flags, args in ((0, '0 1'), (0x200, '1 0')):
+        struct.pack_into('<I', raw, sb + 1312, flags)
+        image.write_bytes(raw)
+        outputs = ubman.run_command_list([
+            f'host bind 0 {image}',
+            f'if ffswrite host 0:0 1000000 /new {args}; then echo BAD; '
+            'else echo REJECTED; fi',
+        ])
+        assert 'REJECTED' in outputs[-1]
+        assert image.read_bytes() == raw

-- 
2.56.1

