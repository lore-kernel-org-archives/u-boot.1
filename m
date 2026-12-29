Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B2E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ab8ip0cj;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=amls2T6J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE6A3607DC;
	Tue, 29 Dec 2026 14:25:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FLBVXryXshiE; Tue, 29 Dec 2026 14:25:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ECCA260707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554346;
	b=LvOXI3pZJUJFVHI/tQyt2mOL1KfblO4jyvZ/4BbNT4T/w5Rvopgx3CtdwGxiUnN+X3xm
	 f5P+4VYP8eYnONSm9+sTSl3TV5dLQoQSubvUl+rp0uFYVlKDqFdwhaQfhPlUwzGPNTus3
	 YH1xPva7iFqsSRnMXUlaHuNeN9fkNgESbO/blGGIGO7sD9i9PVuT/UK32bnQPq5bGKD4F
	 hIJ9shxitISqbPF9akjv8bA7daD43xjvo0gTs+6KLEStBpzMXOc1jw9A1jz/fXkX3ns9z
	 wxo+OAq7bcmC1CLjFoQgxOGo18VRTtgLqQ6C6gkN8DRTNJGxgKDhAG2c2oDtblTr0GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=06TH9LwM28ibyq48qyl2PGoF0sZWJKMvo+SmDdPBeIM=;
	b=IXFIKATdmaeY1aZy7kju2BOvk8txzNz1VXIDhOEkI189aiERcXfTeOmVYHcXHFGicPDS
	 BpUVxYekvdLES9K6B5RJEoY0EJavwSKJsIBHQNCta6ZhUXMjgeJA/V7oEGpB/Kj7i+VPM
	 SbOF5n3Ai5KYfX5U+gn07K/KYNdSPeFm7Gh7eswLfQCjPayQZJCCRKPXM9c6X1M9v86Py
	 +BfLyzJrznrKXMWI8+ZRO8Va0hJCXPQknSUrOYjdnsBT89PW1CUSb6mrGv4L7aHJnhWvL
	 IgQT0UikHOPxOKetYnXlJ5fib530svg0crihY1dfSwiPz1RUKh//UjFIwxlDnTdKwSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554346;
	bh=06TH9LwM28ibyq48qyl2PGoF0sZWJKMvo+SmDdPBeIM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ab8ip0cj9gzcriZk2QDzbNwC8PZ7uANTHCW5nvyQk6ueVw5s0ccBWq5NmA4Oir1Dz
	 mZcyeFQdePaRdXshcS9UWzl+9AmNzrNVu07XnUfdNZ1BovoXY5X7xm/pk/yzIOAEys
	 LxXaEse+n/raCgGRqP5ND6pcXms70Xk7BRJsujYwcOotvZuaAvqF+rPFvHNF5Erf9J
	 sy4slUj+4deiwOdU0TsWXvOnpPRdNcOrXsdUMA0FQ/YoGucunEn2v6ehYVSQ/PnRGp
	 HvE724QUMJmAinS8OkdJzO8ZkwY9O2dRbUGpu06FuuoOv8Z1zN+vLMYESug93KBT7M
	 bTbiEDHmdlFgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECCA260707;
	Tue, 29 Dec 2026 14:25:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 85D5343
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 78089403A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:56:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mnAOYevgJjuY for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 12:56:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 777E5403AA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=amls2T6J
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 777E5403AA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:55:55 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1798548954;
 bh=06TH9LwM28ibyq48qyl2PGoF0sZWJKMvo+SmDdPBeIM=;
 h=From:Subject:Date:To:Cc;
 b=amls2T6J+l+4EPztViSOeSAi4OOhxUax6rCydsB/wF34BLWfA9d3Oje5cmvcOhHMz
 M+AFhAKOlPugpPWPDGui3Zh+zK9U/yU7BFzuAg00+9/zQt2Bi0v1oGMZVxfN2p2pQV
 NHl1XqkF4I+r08ZkXFnN9xebyR2ku29YSIeDew2g=
Subject: [PATCH v4 0/6] Read and write BSD FFS filesystems
Date: Tue, 29 Dec 2026 13:54:48 +0100
Message-Id: <20261229-bsd-ffs-v4-0-55aa49f29d46@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CMAwEv1L5jCWaRkHwFcTBSWxqDgHFUCFV/
 XsTOM5od1YwrsoGl2GFyouaPksDfxggzVTujJobgzu6MLpxwmgZRQzP4eSEiLOXAG39qiz6/ZW
 utz/bJz44vfu9LyIZY6xU0txVjyweu4Vt2wFiAanfiQAAAA==
X-Change-ID: 20261213-bsd-ffs-9672faaed4f6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

As discussed with Tom, I've dual licensed the new FFS files under
GPL-2.0+ OR BSD-2-Clause. The driver is unchanged since v3.

Patches 1-3 add read support for NetBSD FFS and FreeBSD UFS.
Patches 4-6 add optional writes to regular files.

CI needs an image rebuild for makefs. For offsets above 4 GiB
on ARMv7, also apply "fs: Keep 64-bit file positions and sizes
on 32-bit targets".

---
Changes in v4:
- Dual license the new files and rebase on next.
- Use the same names for disk offsets in the tests and the driver.
- Recognise FFSv2ea images from NetBSD makefs in the write tests.
- Link to v3: https://patchwork.ozlabs.org/project/uboot/list/?series=541901

Changes in v3:
- Run the shared basic and symlink read tests on FFS.
- Rebase on next.
- Link to v2: https://patchwork.ozlabs.org/project/uboot/list/?series=541018

Changes in v2:
- Name on-disk offsets and use SZ_* and sizeof() for sizes.
- Share FFS image creation in fs_helper.py and move tests to test_fs/.
- Link to v1: https://patchwork.ozlabs.org/project/uboot/list/?series=540077

---
Behzat Erte (6):
      fs: ffs: Add read support for BSD FFS
      cmd: Add ffsls, ffssize and ffsload
      test: Exercise FFS reads on sandbox
      fs: ffs: Create and extend regular files
      cmd: Add ffswrite for writable FFS volumes
      test: Check FFS allocation and writes past EOF

 MAINTAINERS                           |   10 +
 cmd/Kconfig                           |    7 +
 cmd/Makefile                          |    1 +
 cmd/ffs.c                             |   47 +
 configs/sandbox_defconfig             |    2 +
 doc/usage/cmd/ffs.rst                 |   43 +
 doc/usage/cmd/ffswrite.rst            |   44 +
 fs/Kconfig                            |    2 +
 fs/Makefile                           |    1 +
 fs/ffs/Kconfig                        |   16 +
 fs/ffs/Makefile                       |    4 +
 fs/ffs/ffs.c                          | 1839 +++++++++++++++++++++++++++++++++
 fs/fs.c                               |   23 +
 include/ffs.h                         |   26 +
 include/fs.h                          |    1 +
 test/py/tests/fs_helper.py            |   19 +-
 test/py/tests/test_fs/conftest.py     |   58 +-
 test/py/tests/test_fs/test_ffs.py     |  735 +++++++++++++
 test/py/tests/test_fs/test_symlink.py |   41 +-
 tools/docker/Dockerfile               |    1 +
 20 files changed, 2892 insertions(+), 28 deletions(-)
---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20261213-bsd-ffs-9672faaed4f6

Best regards,
--  
Behzat Erte <berte@netbsd.org>

