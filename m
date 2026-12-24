Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96005606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T98is1kk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgGCt9m5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 736FF40C27;
	Thu, 24 Dec 2026 15:02:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oCSREXAXNDa9; Thu, 24 Dec 2026 15:02:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7239940C1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124552;
	b=hyo85q51MR/5zGnK3VJR+JHqn34BSPgRxchoI1xPIXVHbp3S/ocROi3uv/3rwE9a4RHN
	 CWwYk/SqfAuCYa01v7s4D8gX048ZuBHHnF9PgynGkccNfX7XfwX2tSzM5sHN1yomhWjyP
	 Vw7tuCKFqVMseIN75t56oLpkXXHhonQl4gdB/tXfEI1STxlQ0gktfMEJwQXZrUzqZ/g2x
	 5/9ZNYJpr8hUzp8ZVB6nrjIzTXV9hPs0Wgcy4AeCu2E1Io16L9XBSZiMXetxgtJ1x0jOD
	 8XmeZLj/N2bmOlgmAhEIroPaSl+GgDFECD+AiZyW0UeHb/LRPp9494bS3UP4+XxOTnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2XfO/8xFOqz0fPQD/3b1vJTk4ELEJNtc2elacX1FeJY=;
	b=FvjefNnhFb3SJCR060HyBt8vqAXWTWf1h/scpjCRP81HR8Hzxj7pVxoyCuXTiXV6ZU9j
	 enZYdHoPyBEdwWVqF9pNoa5q+qCuh4bc6v6PBgQLVBfVbZ0/oPG4QjC8A2Jj6HWx4nJjm
	 DKCWo1c0eEFiEe/j6LNbnG18VFIVPFuPZlkry6YaDD/G1mZY4jjB3zOiZkDM5rpgOpbFY
	 e2rEd2TomSMPBvI0821UHgiDx1Yx0S4YuTzwoaBA4z3cdI2ul1Lg+7SklPVYhS62wdhU1
	 PU59Jsi57ce7vwy+ZU75c0H3w2Xac7zLICZ1UbFjh77PWeqXqoZ3YOkRq1qQtkX3i2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124552;
	bh=2XfO/8xFOqz0fPQD/3b1vJTk4ELEJNtc2elacX1FeJY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T98is1kk3Z9SKY9Z35eUuCEmKqaQCafbGbOGOuQo4r3YOGTXBq5hUmvT69Jzjdq3V
	 f3awKpHRcl5K2HBd9z0FDvkN1w8UU9vra2mTlynub3ivG7UC7uCNcx6DAI9us5app0
	 L1zKKgX08BPCuLOwKWU4RphEwysDW/R5hRaw+YQQlo+pZhJtoVO6U5gGWMkretwT4E
	 a8HKUdv8je8fab7D4tDqcC9tXZ2gkRyuIdWrfUYHiBHoi55EvEC+luIEJBeELwhMRu
	 4lxO1UG9HHci5wtcJ3UgYWJWRoe229oXyNFusRmqMbAvuv6wGzt7K9I1sRvmMd/dnd
	 IRXLfwum33muw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7239940C1E;
	Thu, 24 Dec 2026 15:02:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ABA5DD3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:21:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CD068107C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0WCThfKdqTFA for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:21:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6549581061
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=anhtuanpm3939@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XgGCt9m5
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6549581061
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:21:14 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A26B5847DD; Thu, 24 Dec 2026 08:21:12 +0100 (CET)
Received: from mail-qv1-xf2e.google.com (mail-qv1-xf2e.google.com
 [IPv6:2607:f8b0:4864:20::f2e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 70A138056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 08:21:05 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=anhtuanpm3939@gmail.com
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-9265d3719feso1676556d6.3
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 23:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096864; x=1798701664; darn=lists.denx.de;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2XfO/8xFOqz0fPQD/3b1vJTk4ELEJNtc2elacX1FeJY=;
 b=XgGCt9m5IjGTABxlH8+DX48vKpfQGdCTZZM6nMIMnw66d3DFzpxyCVGc9XRNI8x+Zw
 sc9fpDriwv7u6zg/piUsyLo8ps5nqHu8Q2pG7PJsdAGdierIOf4OzQNG2xWJptgd1Oqd
 DqCwEF9Pzf23iPH5vVkhQI0AF3e6/TR9TAiOwoQBE3jTRYM3/JevtLOPh6R/bOZKkQqH
 9NjDlzKgFbWcuDaBch3Ji8jxAdMM77nWJl0dlgTjHF+mBwAYNzDnrf6D8Y/Hd1CiJdPC
 Aqe7ErOanKPd2sge5XrnBWVifmJSZakLjb5AeRP2bULLZttcFsNJA0kQCEr6GE/HhV5r
 d2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096864; x=1798701664;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2XfO/8xFOqz0fPQD/3b1vJTk4ELEJNtc2elacX1FeJY=;
 b=IU4nJDy5J0Auf/5zTqaBMF4srERxRG6syih4i73CV7onPIme2UcGdAUI1iObvk8u9e
 TPMejsfmMB5SnpKp70fTq9wd1A6+PPPpqsNKrwAwnWMn67gbPuY+3Mb58gwS4707Sric
 bkA6QuGJbMDyTij/socHIUfKNRahfZAREcCK5ETxwdc+dja0uREKxZYVe1jYw4eXXVeW
 4L2RPL6OpAy7vverOKeyshxEIGDbt7JyUy/rNq7iMPlamMRLfiopV0jB2jIhNa1hjf5i
 jP8rQ7SsQaQkf2NWL2rCvtOTVlKFxfq2VXP+M5J21VsWy10Oy6x8cgvV2UL2m164fsjo
 92yw==
X-Gm-Message-State: AB4q+uFLAUxaF98NFxH4Aa+nImqQpvzGUws0W5KNVsBDLbi+ckyK59tR
 U9fVNA7FMSkXEUkQqHb1Ir5+Pgq/WvdJYggW8r2IUd+SFge8IXEsYAP3zsibGSIah0J3dYJD9Zb
 JdmWozmPuDIoUg88WBLr/0VhepDgbdH6TTeaJ
X-Gm-Gg: AZFdTZeze2LSAqb7bK3R4dCByaT3VgO48sytnEuacmFZ1VIvGFc7zXi7pBJXkeOjCfK
 G7FNGfDmK7Kyblvs9T0gAA2dXdSD6Pz1qyGCILYo6DqNTkNVp0bzg/nDu/spZMZn3yLMfidsMFP
 kS7Sy3Mawbt13nNGfCRNu+2yxKGyk2pqAb63JmmYv2ribEb9Bv6ea+ubU8VX27huUz1/mEv0zFW
 DBj1XirBARplyT70l7QRidE6zkcHcGtERfbCfwBIClckvWB9+Iq3St06FaSgRytvsbwv84w6/oq
 p/SfzAFc4OWtYoxPsFTuP5aICyE3fdl1bwy6G31WFvt4tINtUE6ASRefBZitsE8oDY5wUa4T9XH
 Jgk3LdWg5xGtQJJB5uuEhEpi3DTCrgJ+8DyIEdlWbCD15URuCfgG0RurFexXgLPmPZifq1CbTSg
 TkXMjCmzXX4fERAkxKMK8FCO2ihX96OzKhT3/Dc8QH/K0zGfToSz7L8WGLVswkUUgWcXC9yjOoj
 uZIAv3wswyBmX9A0UOEzNpAvxVifuyMjzSDQnNxppKocAbFUiyIihIFgBsggV2/7K/OziASLg4y
 mhJm5sAK4yazHHoBakfDp+EU4K0RpZL0UV0hH7n3YQ==
X-Received: by 2002:a05:6214:43c2:b0:924:80d0:cbcc with SMTP id
 6a1803df08f44-9249fc99973mr126897026d6.28.1798096864119; Wed, 23 Dec 2026
 23:21:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 02:21:03 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?VHXhuqVuIFbDtSBMw6ogQW5o?= <anhtuanpm3939@gmail.com>
Date: Thu, 24 Dec 2026 02:21:03 -0500
X-Gm-Features: Aa3M54p_uYMJyjoXx3AAju7P0OeeFfl6iLwF-Tzombslp7hancGG5z2NrePDemg
Message-ID: <CAF8p9v-ghwoNgNRdOiWx4o+UoJz_Z=Vd3KhLbZEy235K8pEXxA@mail.gmail.com>
Subject: [Security] Three additional verified bugs in Fastboot-TCP, CRAMFS,
 and EFI Capsule item_offset_list (U-Boot 2027.01-rc5)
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
	SPF_FAIL,SPF_HELO_NONE autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello U-Boot Maintainers and Tom,

Following up on my two previous reports, here is the final batch of
three verified memory-safety bugs in Das U-Boot (tested on master commit
904d52b8 / 2027.01-rc5, Sandbox build with CONFIG_ASAN=y). Each entry
includes root-cause analysis, exact Sandbox/ASan reproduction output,
honest scope caveats, and a suggested fix.

Researcher: Vo Le Anh Tuan (Swinburne University of Technology)
Contact:    anhtuanpm3939@gmail.com

========================================================================
1. [High] Fastboot-over-TCP unbounded memcpy -> 74-byte BSS overflow
   File: net/fastboot_tcp.c:16, 76-81 (tcp_stream_rx)
========================================================================

Root Cause:
In net/fastboot_tcp.c:16, `rxbuf` is a 74-byte BSS global:
    static char rxbuf[sizeof(u64) + FASTBOOT_COMMAND_LEN + 1];
In tcp_stream_rx() (lines 76-81):
    memcpy(rxbuf + rx_offs - data_read, buf, len);
There is no bounds check against `sizeof(rxbuf)`. On the first data
segment (`data_read == 0`), net/tcp.c:947-951 passes untrimmed
`payload_len` (up to ~1460 bytes per TCP frame) before the "FB01"
handshake check in on_rcv_nxt_update(), overflowing `rxbuf` into
adjacent BSS variables (`txbuf`, `data_read`, etc.).

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y,
CONFIG_TCP_FUNCTION_FASTBOOT=y):
Direct sandbox harness calling `tcp_stream_rx(NULL, 0, payload, 200)`
with `data_read = 0`:
    ERROR: AddressSanitizer: global-buffer-overflow ... WRITE of size 8
    #0 memcpy                         lib/string.c:557
    #1 tcp_stream_rx                  net/fastboot_tcp.c:78
    0x...bc8a is located 0 bytes after global variable 'rxbuf' ... of size 74
    SUMMARY: AddressSanitizer: global-buffer-overflow ... in memcpy
    (exit 134)

Caveat: Direct-call sandbox harness; requires CONFIG_TCP_FUNCTION_FASTBOOT
and active fastboot-over-TCP mode.

Suggested Fix:
Validate `rx_offs >= data_read` and `(rx_offs - data_read) + len <=
sizeof(rxbuf)` (overflow-safe) in tcp_stream_rx() before memcpy().

========================================================================
2. [High] CRAMFS symlink decompression heap overflow
   Files: fs/cramfs/cramfs.c:101-108, fs/cramfs/uncompress.c:32-42
========================================================================

Root Cause:
In cramfs_uncompress_link() (fs/cramfs/cramfs.c:101-108):
    size = CRAMFS_24(inode->size);
    link = malloc(size + 1);
    if (cramfs_uncompress(begin, offset, (ulong)link) != size) ...

cramfs_uncompress_block() (fs/cramfs/uncompress.c:42) sets
`stream.avail_out = 4096 * 2` (8192) regardless of the allocated
destination capacity (`size + 1`). The length check `!= size` at line
107 runs only AFTER inflate() has already overflowed `link`.

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y, CONFIG_FS_CRAMFS=y):
In-memory CRAMFS symlink inode with `size = 16` (`malloc(17)`) and a
28-byte zlib stream decompressing to 4,096 'A' (0x41) bytes, invoking
cramfs_uncompress_link():
    cramfs_symlink_poc: inode.size=16, malloc(17), zlib stream len=28
for 4096 A bytes
    SUMMARY: AddressSanitizer: SEGV ... common/dlmalloc.c:833 in
do_check_inuse_chunk
    #0 do_check_inuse_chunk        common/dlmalloc.c:833
    #3 cramfs_uncompress_link      fs/cramfs/cramfs.c:108
    Register rax = 0x4141414141414140
    (exit 134)

Caveat: Synthetic in-memory inode harness (not a full .cramfs image);
U-Boot uses dlmalloc rather than ASan's heap allocator, so the overflow
manifests as a dlmalloc metadata corruption crash with controlled 0x41
bytes in `rax`.

Suggested Fix:
Pass the remaining destination capacity into cramfs_uncompress() and
cramfs_uncompress_block(), clamping `stream.avail_out` to the remaining
buffer size and rejecting streams that expand past `size`.

========================================================================
3. [Med-High] EFI FMP capsule `item_offset_list[]` unbounded OOB read
   File: lib/efi_loader/efi_capsule.c:600-611 (line 604)
========================================================================

Root Cause:
In efi_capsule_update_firmware() (lib/efi_loader/efi_capsule.c:600-611),
the loop iterates `item` from `embedded_driver_count` up to
`embedded_driver_count + payload_item_count` (both attacker-controlled
u16 fields up to 0xFFFF each) and dereferences
`capsule->item_offset_list[item]` at line 604 BEFORE checking that
`(embedded_driver_count + payload_item_count) * sizeof(u64) +
sizeof(*capsule) <= capsule_size`, allowing up to ~1 MiB of OOB reads
past a small capsule buffer.

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y):
A 128-byte FMP capsule with `embedded_driver_count = 0xffff` and
`payload_item_count = 0xffff` (with backing memory past byte 128
explicitly poisoned via `__asan_poison_memory_region(buf + 128, ...)`
because U-Boot dlmalloc is not ASan-shadowed):
    ERROR: AddressSanitizer: use-after-poison ... READ of size 8
    #0 efi_capsule_update_firmware     lib/efi_loader/efi_capsule.c:605
    SUMMARY: AddressSanitizer: use-after-poison ... in
efi_capsule_update_firmware
    (exit 134)

Caveat: ASan-assisted direct parser harness (`__asan_poison_memory_region`
used to detect the OOB read over dlmalloc), not an end-to-end ESP FAT
`efidebug capsule disk-update`.

Suggested Fix:
Before entering the loop at line 600, verify with overflow-safe
arithmetic that `sizeof(*capsule) + ((size_t)embedded_driver_count +
(size_t)payload_item_count) * sizeof(u64) <= capsule_size`.

========================================================================

All reproduction logs and harnesses are available upon request. Happy
to test patches or assist with coordination.

Best regards,
Vo Le Anh Tuan
Cybersecurity Student, Swinburne University of Technology
anhtuanpm3939@gmail.com
