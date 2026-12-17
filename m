Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2263606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JhC6M0tz;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=1/ADBZEV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB9DC41136;
	Thu, 17 Dec 2026 14:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 76NTTVHeIfcg; Thu, 17 Dec 2026 14:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 474A441120
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519311;
	b=o7ScJYEOk5Fc1wOrPLNNG670neyx2fEVyR+efP6kQIZEgR1ic5Ba9WZ6CMqs8IDoRCX0
	 hKL1ugAALmSiLjJE+ocHa+fQ/Bi4i/2ZFplw/mhf6b3Xsd8j+iEXj1zpdDkNWK22wlYWa
	 16fpUKz7WS0Y2iGIOWce/06hLWbCKsWYmsaITqXT+fUaGXxLpSHkIZnO1R6qLEg6gc/ou
	 U6BdO4jiRQPKcC3ndDoFNIozUnpMhuW/EJbppUf9CJYATRUx2roTgCeaJ+fBVWe0GDQK9
	 nwBSLSuomF0cs7btT4YAxCd+XmE5tar7WRJIm7s1EPX9EUEApwHFzkIKhl1KDQxtXMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6tnPo99zzO/ZRl/pD3BR34bibIXgCHyu9e3Q8h9zV74=;
	b=WPxSMX21qiIhjJRrRZTeperwLvgJWXwOAsgXwHqUBJhupGtfIKu3vTdxMbjdQNZVji8M
	 2Qeq72JresPuwzrt2fEgFyZHLRLKG4YtPtetkpNbYtdhb+dPNWH52NNa0afWGm/w9Fezl
	 s2M6gTqrRLWqejggGwp2/t7JZHLW+S4+qhI3dgXEd1Opa2uIQhKAqkmvajG1RN2CGiU6P
	 29r9MCpfoIReBFjvQhrw8Fn288lRdNVGToUTXTqSvbEY32+OBw/JTKG7f1rxTyX+GUG5u
	 GbJ6rACPzvcdQzhooyhIPBc60DEGxLyh5mP2Hleg/Nu+iVosB3hl+gt87ho+Dm3IAtQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b="1/ADBZEV";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519311;
	bh=6tnPo99zzO/ZRl/pD3BR34bibIXgCHyu9e3Q8h9zV74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JhC6M0tz9xPeuR/NDn5Apm/4hXjVU0CRZbXSzWPDp35zVcEpdn1anheoBiwSl1Xd4
	 BiRQDHtDOCbDFhJMwtQMX6NzgAxB6QsLdgE0EgUJJSzWX1WF6XRMjH8qiEJT58z5zV
	 u+HgUWmlHOAtHv2sBbh8SHn+Zhl3Gjb/T5xRDdWecl0e07oxReeg2B1Io3JotMfVFq
	 Mg4RWOKTp9Cgy3qfcsa86evRPtb9KgrTwwBz/hVni64U2NiY3Fmqc919W+LSRMJG58
	 eDJeDpM+4cDAb8uvqnxQ42N3zjfGx+5lCjrRApmUynjkZCE+066kHP9ZoY0wcb0yg4
	 YCqHUbPrFnhJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 474A441120;
	Thu, 17 Dec 2026 14:55:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E6C71BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10BC440C51
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GfSXMijisO46 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88EAA40CB4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=1/ADBZEV
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88EAA40CB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:38 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518377;
 bh=6tnPo99zzO/ZRl/pD3BR34bibIXgCHyu9e3Q8h9zV74=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=1/ADBZEVQRPT/rVwR43m7ThKfjF+uf7r6zCGY7g9u1IzmvG7XocXR4RKNLNW5f/t4
 pbi9406+Uy4pmu17NuWRTSqMeW+aXWEB+BG7ON3fxgDl65kyL0hBBquu3+P9BAV3t3
 8gczRvuu0YdOFHOwssxaY3p8R169GDl+msUnOZj8=
Date: Thu, 17 Dec 2026 15:05:43 +0100
Subject: [PATCH v2 1/6] fs: ffs: Add read support for BSD FFS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-bsd-ffs-v2-1-f215daf35391@netbsd.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Load kernels and EFI loaders directly from NetBSD FFS and FreeBSD
UFS partitions so boot files need not be copied to a separate volume.
Use the superblock magic to select the inode layout and byte order.

This revisits the NetBSD u-boot-ffs project discussed on port-arm
on 23 February 2018 (msg004650).

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v2:
- Name inode and directory offsets. Use SZ_* and sizeof() for sizes.
---
 MAINTAINERS     |   6 +
 fs/Kconfig      |   2 +
 fs/Makefile     |   1 +
 fs/ffs/Kconfig  |   8 +
 fs/ffs/Makefile |   4 +
 fs/ffs/ffs.c    | 541 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/fs.c         |  22 +++
 include/ffs.h   |  24 +++
 include/fs.h    |   1 +
 9 files changed, 609 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6f8be11220a..963c0b1ee70 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1060,6 +1060,12 @@ F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	test/dm/fastboot.c
 
+FFS FILESYSTEM
+M:	Behzat Erte <berte@netbsd.org>
+S:	Maintained
+F:	fs/ffs/
+F:	include/ffs.h
+
 FIRMWARE HANDOFF AND BLOBLIST
 M:	Raymond Mao <raymondmaoca@gmail.com>
 S:	Maintained
diff --git a/fs/Kconfig b/fs/Kconfig
index e4aa726ea35..2ac5b27fbcf 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -28,4 +28,6 @@ source "fs/erofs/Kconfig"
 
 source "fs/9p/Kconfig"
 
+source "fs/ffs/Kconfig"
+
 endmenu
diff --git a/fs/Makefile b/fs/Makefile
index 5aa34b39172..945a5f41bc8 100644
--- a/fs/Makefile
+++ b/fs/Makefile
@@ -27,5 +27,6 @@ obj-$(CONFIG_CMD_ZFS) += zfs/
 obj-$(CONFIG_FS_SQUASHFS) += squashfs/
 obj-$(CONFIG_FS_EROFS) += erofs/
 obj-$(CONFIG_FS_9P) += 9p/
+obj-$(CONFIG_FS_FFS) += ffs/
 endif
 obj-y += fs_internal.o
diff --git a/fs/ffs/Kconfig b/fs/ffs/Kconfig
new file mode 100644
index 00000000000..f5d8035906d
--- /dev/null
+++ b/fs/ffs/Kconfig
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+config FS_FFS
+	bool "BSD FFS support"
+	help
+	  Read NetBSD FFSv1/FFSv2 and FreeBSD UFS1/UFS2 filesystems
+	  with the generic ls, size and load commands.
diff --git a/fs/ffs/Makefile b/fs/ffs/Makefile
new file mode 100644
index 00000000000..7c5c4663b96
--- /dev/null
+++ b/fs/ffs/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 Behzat Erte <berte@netbsd.org>
+
+obj-y += ffs.o
diff --git a/fs/ffs/ffs.c b/fs/ffs/ffs.c
new file mode 100644
index 00000000000..87b6de9847d
--- /dev/null
+++ b/fs/ffs/ffs.c
@@ -0,0 +1,541 @@
+// SPDX-License-Identifier: GPL-2.0+
+/* Copyright 2026 Behzat Erte <berte@netbsd.org> */
+
+#include <blk.h>
+#include <ffs.h>
+#include <fs.h>
+#include <limits.h>
+#include <malloc.h>
+#include <memalign.h>
+#include <part.h>
+#include <asm/unaligned.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/log2.h>
+#include <linux/sizes.h>
+#include <linux/stat.h>
+#include <linux/string.h>
+
+#define UFS1_MAGIC	0x011954
+#define UFS2_MAGIC	0x19540119
+#define UFS2EA_MAGIC	0x19012038
+#define UFS_ROOT_INO	2
+#define UFS_NDIRECT	12
+#define UFS_NINDIRECT	3
+#define UFS_DIRBLKSIZ	SZ_512
+#define UFS_PATH_MAX	SZ_1K
+#define UFS_MAXSYMLINKS	8
+#define UFS_IO_BUFSIZE	SZ_64K
+#define UFS_FLAGS_UPDATED 0x80
+
+#define UFS_MAXFRAG	8
+#define UFS_MAXNAMLEN	255
+#define UFS_SBLOCK_UFS1	SZ_8K
+#define UFS_SBLOCK_UFS2	SZ_64K
+#define UFS_SBLOCK_PIGGY SZ_256K
+#define UFS1_INODE_SIZE	SZ_128
+#define UFS2_INODE_SIZE	SZ_256
+#define UFS_DIR_HDRLEN	8
+#define UFS_DIR_ALIGN	4
+#define UFS_DIR_RECLEN	4
+#define UFS_DIR_OLD_NAMLEN 6
+#define UFS_DIR_TYPE	6
+#define UFS_DIR_NAMLEN	7
+
+enum ufs_inode_offset {
+	UFS1_SIZE = 8,
+	UFS1_DB = 40,
+	UFS2_SIZE = 16,
+	UFS2_DB = 112,
+};
+
+enum ufs_super_offset {
+	SB_IBLKNO = 16,
+	SB_CGOFFSET = 24,
+	SB_CGMASK = 28,
+	SB_OLD_SIZE = 36,
+	SB_NCG = 44,
+	SB_BSIZE = 48,
+	SB_FSIZE = 52,
+	SB_FRAG = 56,
+	SB_IPG = 184,
+	SB_FPG = 188,
+	SB_OLD_FLAGS = 211,
+	SB_SBLOCKLOC = 1000,
+	SB_SIZE = 1080,
+	SB_MAXSYMLINKLEN = 1320,
+	SB_MAGIC = 1372,
+};
+
+struct ufs_mount {
+	struct blk_desc *blk;
+	struct disk_partition part;
+	u8 *sector;
+	u64 cached_sector;
+	u64 fs_bytes;
+	u32 iblkno, cgoffset, cgmask, ncg;
+	u32 bsize, fsize, frag, ipg, fpg;
+	u32 inode_size, ptr_size, inline_link_size;
+	bool big_endian, v2, old_dir;
+};
+
+struct ufs_inode {
+	u64 size;
+	u16 mode;
+	u8 blocks[(UFS_NDIRECT + UFS_NINDIRECT) * sizeof(u64)];
+};
+
+struct ufs_dir {
+	struct fs_dir_stream stream;
+	struct ufs_inode inode;
+	struct fs_dirent entry;
+	u64 pos;
+};
+
+static struct ufs_mount mount;
+
+static u16 disk16(const void *p)
+{
+	return mount.big_endian ? get_unaligned_be16(p) : get_unaligned_le16(p);
+}
+
+static u32 disk32(const void *p)
+{
+	return mount.big_endian ? get_unaligned_be32(p) : get_unaligned_le32(p);
+}
+
+static u64 disk64(const void *p)
+{
+	return mount.big_endian ? get_unaligned_be64(p) : get_unaligned_le64(p);
+}
+
+static int read_bytes(u64 offset, void *buf, unsigned int len)
+{
+	struct blk_desc *blk = mount.blk;
+	u64 sector = offset >> blk->log2blksz;
+	unsigned int skip = offset & (blk->blksz - 1);
+	u8 *out = buf;
+
+	if (!len)
+		return 0;
+	if ((mount.fs_bytes && (offset >= mount.fs_bytes || len > mount.fs_bytes - offset)) ||
+	    sector >= mount.part.size ||
+	    ((skip + (u64)len - 1) >> blk->log2blksz) >= mount.part.size - sector)
+		return -EIO;
+
+	while (len) {
+		unsigned int blocks = min_t(unsigned int, len, UFS_IO_BUFSIZE) >> blk->log2blksz;
+		unsigned int chunk = min_t(unsigned int, len, blk->blksz - skip);
+
+		if (!skip && blocks > 1) {
+			mount.cached_sector = U64_MAX;
+			if (blk_dread(blk, mount.part.start + sector, blocks,
+				      mount.sector) != blocks)
+				return -EIO;
+			chunk = blocks << blk->log2blksz;
+			memcpy(out, mount.sector, chunk);
+			out += chunk;
+			len -= chunk;
+			sector += blocks;
+			continue;
+		}
+		if (sector != mount.cached_sector) {
+			mount.cached_sector = U64_MAX;
+			if (blk_dread(blk, mount.part.start + sector, 1,
+				      mount.sector) != 1)
+				return -EIO;
+			mount.cached_sector = sector;
+		}
+		memcpy(out, mount.sector + skip, chunk);
+		out += chunk;
+		len -= chunk;
+		skip = 0;
+		sector++;
+	}
+	return 0;
+}
+
+void ffs_close(void)
+{
+	free(mount.sector);
+	memset(&mount, 0, sizeof(mount));
+}
+
+int ffs_probe(struct blk_desc *blk, struct disk_partition *part)
+{
+	static const u32 locations[] = {
+		UFS_SBLOCK_UFS2, UFS_SBLOCK_UFS1, 0, UFS_SBLOCK_PIGGY,
+	};
+	u8 sb[SB_MAGIC + sizeof(u32)];
+
+	ffs_close();
+	if (!blk || !is_power_of_2(blk->blksz) || blk->blksz < SZ_512 ||
+	    blk->blksz > SZ_64K || part->start >= blk->lba ||
+	    part->size > blk->lba - part->start)
+		return -EINVAL;
+	mount.sector = memalign(ARCH_DMA_MINALIGN, UFS_IO_BUFSIZE);
+	if (!mount.sector)
+		return -ENOMEM;
+	mount.cached_sector = U64_MAX;
+	mount.blk = blk;
+	mount.part = *part;
+
+	for (int i = 0; i < ARRAY_SIZE(locations); i++) {
+		u64 fragments, last_sector;
+		u32 magic;
+
+		if (read_bytes(locations[i], sb, sizeof(sb)))
+			continue;
+		mount.big_endian = false;
+		magic = disk32(sb + SB_MAGIC);
+		if (magic != UFS1_MAGIC && magic != UFS2_MAGIC &&
+		    magic != UFS2EA_MAGIC) {
+			mount.big_endian = true;
+			magic = disk32(sb + SB_MAGIC);
+		}
+		if ((magic != UFS1_MAGIC && magic != UFS2_MAGIC &&
+		     magic != UFS2EA_MAGIC) ||
+		    (locations[i] == UFS_SBLOCK_UFS2 && magic == UFS1_MAGIC))
+			continue;
+
+		mount.v2 = magic != UFS1_MAGIC;
+		if (mount.v2 && disk64(sb + SB_SBLOCKLOC) != locations[i])
+			continue;
+		fragments = (mount.v2 || (sb[SB_OLD_FLAGS] & UFS_FLAGS_UPDATED)) ?
+			    disk64(sb + SB_SIZE) : disk32(sb + SB_OLD_SIZE);
+		mount.iblkno = disk32(sb + SB_IBLKNO);
+		mount.cgoffset = disk32(sb + SB_CGOFFSET);
+		mount.cgmask = disk32(sb + SB_CGMASK);
+		mount.ncg = disk32(sb + SB_NCG);
+		mount.bsize = disk32(sb + SB_BSIZE);
+		mount.fsize = disk32(sb + SB_FSIZE);
+		mount.frag = disk32(sb + SB_FRAG);
+		mount.ipg = disk32(sb + SB_IPG);
+		mount.fpg = disk32(sb + SB_FPG);
+		mount.inode_size = mount.v2 ? UFS2_INODE_SIZE : UFS1_INODE_SIZE;
+		mount.ptr_size = mount.v2 ? sizeof(u64) : sizeof(u32);
+		mount.inline_link_size = disk32(sb + SB_MAXSYMLINKLEN);
+		mount.old_dir = (s32)mount.inline_link_size <= 0;
+
+		if (!is_power_of_2(mount.bsize) || mount.bsize < SZ_4K ||
+		    mount.bsize > SZ_64K || !is_power_of_2(mount.fsize) ||
+		    mount.fsize < SZ_512 || !mount.frag || mount.frag > UFS_MAXFRAG ||
+		    mount.bsize / mount.fsize != mount.frag ||
+		    mount.iblkno >= mount.fpg || mount.ipg <= UFS_ROOT_INO ||
+		    !mount.ncg || mount.cgoffset > mount.fpg || !fragments ||
+		    fragments > (U64_MAX >> ilog2(mount.fsize)))
+			continue;
+		mount.fs_bytes = fragments << ilog2(mount.fsize);
+		last_sector = (mount.fs_bytes - 1) >> blk->log2blksz;
+		if (last_sector < part->size)
+			return 0;
+		mount.fs_bytes = 0;
+	}
+	ffs_close();
+	return -EINVAL;
+}
+
+static int fragment_offset(u64 frag, u64 *offset)
+{
+	if (frag > (U64_MAX >> ilog2(mount.fsize)))
+		return -EIO;
+	*offset = frag << ilog2(mount.fsize);
+	return 0;
+}
+
+static int get_inode(u32 number, struct ufs_inode *inode)
+{
+	u32 group = number / mount.ipg;
+	u32 index = number % mount.ipg;
+	u32 inopb = mount.bsize / mount.inode_size;
+	u64 group_start = (u64)group * mount.fpg;
+	u64 within_group = mount.iblkno + (u64)(index / inopb) * mount.frag;
+	u64 offset;
+	u8 raw[UFS2_INODE_SIZE];
+	int ret;
+
+	if (!mount.v2)
+		within_group += (u64)mount.cgoffset * (group & ~mount.cgmask);
+	if (group >= mount.ncg || within_group >= mount.fpg ||
+	    fragment_offset(group_start + within_group, &offset))
+		return -EIO;
+	index = (index % inopb) * mount.inode_size;
+	if (offset > U64_MAX - index)
+		return -EIO;
+	offset += index;
+	ret = read_bytes(offset, raw, mount.inode_size);
+	if (ret)
+		return ret;
+	inode->mode = disk16(raw);
+	inode->size = disk64(raw + (mount.v2 ? UFS2_SIZE : UFS1_SIZE));
+	memcpy(inode->blocks, raw + (mount.v2 ? UFS2_DB : UFS1_DB),
+	       (UFS_NDIRECT + UFS_NINDIRECT) * mount.ptr_size);
+	return inode->size > S64_MAX ? -EIO : 0;
+}
+
+static u64 block_ptr(const u8 *ptr)
+{
+	return mount.v2 ? disk64(ptr) : disk32(ptr);
+}
+
+static int indirect_path(u64 index, u32 *root, u32 slots[UFS_NINDIRECT])
+{
+	u32 fanout = mount.bsize / mount.ptr_size;
+	u64 span = fanout;
+	u32 level;
+
+	for (level = 0; level < UFS_NINDIRECT; level++) {
+		if (index < span)
+			break;
+		index -= span;
+		span *= fanout;
+	}
+	if (level == UFS_NINDIRECT)
+		return -EFBIG;
+	*root = level;
+	for (u32 depth = 0; depth <= level; depth++) {
+		span /= fanout;
+		slots[depth] = index / span;
+		index %= span;
+	}
+	return 0;
+}
+
+static int map_block(const struct ufs_inode *inode, u64 index, u64 *frag)
+{
+	u32 level, slots[UFS_NINDIRECT];
+	int ret;
+
+	if (index < UFS_NDIRECT) {
+		*frag = block_ptr(inode->blocks + index * mount.ptr_size);
+		return 0;
+	}
+	ret = indirect_path(index - UFS_NDIRECT, &level, slots);
+	if (ret)
+		return ret;
+	*frag = block_ptr(inode->blocks + (UFS_NDIRECT + level) * mount.ptr_size);
+	for (u32 depth = 0; depth <= level && *frag; depth++) {
+		u64 offset;
+		u8 raw[sizeof(u64)];
+
+		if (fragment_offset(*frag, &offset) ||
+		    offset >= mount.fs_bytes || mount.bsize > mount.fs_bytes - offset)
+			return -EIO;
+		ret = read_bytes(offset + slots[depth] * mount.ptr_size, raw,
+				 mount.ptr_size);
+		if (ret)
+			return ret;
+		*frag = block_ptr(raw);
+	}
+	return 0;
+}
+
+static int read_inode(const struct ufs_inode *inode, u64 pos, void *buf, u64 len)
+{
+	u8 *out = buf;
+
+	if (pos > inode->size || len > inode->size - pos)
+		return -EIO;
+	while (len) {
+		u32 skip = pos & (mount.bsize - 1);
+		u32 chunk = min_t(u64, len, mount.bsize - skip);
+		u64 frag, offset;
+		int ret = map_block(inode, pos >> ilog2(mount.bsize), &frag);
+
+		if (ret)
+			return ret;
+		if (frag) {
+			if (fragment_offset(frag, &offset) || offset > U64_MAX - skip)
+				return -EIO;
+			ret = read_bytes(offset + skip, out, chunk);
+			if (ret)
+				return ret;
+		} else {
+			memset(out, 0, chunk);
+		}
+		pos += chunk;
+		out += chunk;
+		len -= chunk;
+	}
+	return 0;
+}
+
+static u16 dir_namelen(const u8 *entry)
+{
+	if (mount.old_dir)
+		return disk16(entry + UFS_DIR_OLD_NAMLEN);
+
+	return entry[UFS_DIR_NAMLEN];
+}
+
+static int next_entry(const struct ufs_inode *dir, u64 *pos, u32 *number,
+		      char *name)
+{
+	while (*pos < dir->size) {
+		u8 header[UFS_DIR_HDRLEN];
+		u16 reclen, namelen;
+		int ret = read_inode(dir, *pos, header, sizeof(header));
+
+		if (ret)
+			return ret;
+		reclen = disk16(header + UFS_DIR_RECLEN);
+		*number = disk32(header);
+		if (reclen < sizeof(header) || reclen % UFS_DIR_ALIGN ||
+		    reclen > dir->size - *pos ||
+		    reclen > UFS_DIRBLKSIZ - (*pos & (UFS_DIRBLKSIZ - 1)))
+			return -EIO;
+		*pos += reclen;
+		if (!*number)
+			continue;
+		namelen = dir_namelen(header);
+		if (!namelen || namelen > UFS_MAXNAMLEN || namelen >= reclen - sizeof(header))
+			return -EIO;
+		ret = read_inode(dir, *pos - reclen + sizeof(header), name, namelen);
+		if (ret)
+			return ret;
+		name[namelen] = '\0';
+		return 0;
+	}
+	return -ENOENT;
+}
+
+static int lookup(const char *path, struct ufs_inode *inode)
+{
+	char link[UFS_PATH_MAX];
+	unsigned int links = 0;
+	u32 current = UFS_ROOT_INO;
+	int ret = get_inode(current, inode);
+
+	while (!ret) {
+		char name[UFS_MAXNAMLEN + 1];
+		const char *end;
+		u32 number;
+		u64 pos = 0;
+
+		while (*path == '/')
+			path++;
+		if (!*path)
+			return 0;
+		if (!S_ISDIR(inode->mode))
+			return -ENOTDIR;
+		end = strchrnul(path, '/');
+		do {
+			ret = next_entry(inode, &pos, &number, name);
+			if (ret)
+				return ret;
+		} while (strlen(name) != end - path || memcmp(name, path, end - path));
+		ret = get_inode(number, inode);
+		if (ret)
+			return ret;
+		if (S_ISLNK(inode->mode)) {
+			size_t suffix = strlen(end) + 1;
+
+			if (++links > UFS_MAXSYMLINKS)
+				return -ELOOP;
+			if (!inode->size || suffix > sizeof(link) ||
+			    inode->size > sizeof(link) - suffix)
+				return -ENAMETOOLONG;
+			memmove(link + inode->size, end, suffix);
+			if (!mount.old_dir && inode->size < mount.inline_link_size &&
+			    inode->size <= (UFS_NDIRECT + UFS_NINDIRECT) * mount.ptr_size) {
+				memcpy(link, inode->blocks, inode->size);
+			} else {
+				ret = read_inode(inode, 0, link, inode->size);
+				if (ret)
+					return ret;
+			}
+			if (memchr(link, '\0', inode->size))
+				return -EIO;
+			if (link[0] == '/')
+				current = UFS_ROOT_INO;
+			ret = get_inode(current, inode);
+			path = link;
+		} else {
+			current = number;
+			path = end;
+		}
+	}
+	return ret;
+}
+
+int ffs_size(const char *path, loff_t *size)
+{
+	struct ufs_inode inode;
+	int ret = lookup(path, &inode);
+
+	if (ret)
+		return ret;
+	if (!S_ISREG(inode.mode))
+		return -EINVAL;
+	*size = inode.size;
+	return 0;
+}
+
+int ffs_exists(const char *path)
+{
+	struct ufs_inode inode;
+
+	return !lookup(path, &inode);
+}
+
+int ffs_read(const char *path, void *buf, loff_t offset, loff_t len,
+	     loff_t *actual)
+{
+	struct ufs_inode inode;
+	int ret = lookup(path, &inode);
+
+	*actual = 0;
+	if (ret)
+		return ret;
+	if (!S_ISREG(inode.mode) || offset < 0 || len < 0 ||
+	    (u64)offset > inode.size)
+		return -EINVAL;
+	len = len ? min_t(u64, len, inode.size - offset) : inode.size - offset;
+	ret = read_inode(&inode, offset, buf, len);
+	if (!ret)
+		*actual = len;
+	return ret;
+}
+
+int ffs_opendir(const char *path, struct fs_dir_stream **stream)
+{
+	struct ufs_dir *dir = calloc(1, sizeof(*dir));
+	int ret;
+
+	if (!dir)
+		return -ENOMEM;
+	ret = lookup(path, &dir->inode);
+	if (!ret && !S_ISDIR(dir->inode.mode))
+		ret = -ENOTDIR;
+	if (ret) {
+		free(dir);
+		return ret;
+	}
+	*stream = &dir->stream;
+	return 0;
+}
+
+int ffs_readdir(struct fs_dir_stream *stream, struct fs_dirent **entry)
+{
+	struct ufs_dir *dir = container_of(stream, struct ufs_dir, stream);
+	struct ufs_inode inode;
+	u32 number;
+	int ret;
+
+	ret = next_entry(&dir->inode, &dir->pos, &number, dir->entry.name);
+	if (ret)
+		return ret;
+	ret = get_inode(number, &inode);
+	if (ret)
+		return ret;
+	dir->entry.size = inode.size;
+	dir->entry.type = S_ISDIR(inode.mode) ? FS_DT_DIR :
+			  S_ISLNK(inode.mode) ? FS_DT_LNK : FS_DT_REG;
+	*entry = &dir->entry;
+	return 0;
+}
+
+void ffs_closedir(struct fs_dir_stream *stream)
+{
+	free(container_of(stream, struct ufs_dir, stream));
+}
diff --git a/fs/fs.c b/fs/fs.c
index b18ccec8cb4..e450600c30f 100644
--- a/fs/fs.c
+++ b/fs/fs.c
@@ -33,6 +33,7 @@
 #include <erofs.h>
 #include <exfat.h>
 #include <9pfs.h>
+#include <ffs.h>
 
 static struct blk_desc *fs_dev_desc;
 static int fs_dev_part;
@@ -421,6 +422,27 @@ static struct fstype_info fstypes[] = {
 		.ln = fs_ln_unsupported,
 		.rename = fs_rename_unsupported,
 	},
+#endif
+#if CONFIG_IS_ENABLED(FS_FFS)
+	{
+		.fstype = FS_TYPE_FFS,
+		.name = "ffs",
+		.probe = ffs_probe,
+		.opendir = ffs_opendir,
+		.readdir = ffs_readdir,
+		.closedir = ffs_closedir,
+		.ls = fs_ls_generic,
+		.read = ffs_read,
+		.size = ffs_size,
+		.close = ffs_close,
+		.exists = ffs_exists,
+		.uuid = fs_uuid_unsupported,
+		.write = fs_write_unsupported,
+		.ln = fs_ln_unsupported,
+		.unlink = fs_unlink_unsupported,
+		.mkdir = fs_mkdir_unsupported,
+		.rename = fs_rename_unsupported,
+	},
 #endif
 	{
 		.fstype = FS_TYPE_ANY,
diff --git a/include/ffs.h b/include/ffs.h
new file mode 100644
index 00000000000..4eae5f8386f
--- /dev/null
+++ b/include/ffs.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/* Copyright 2026 Behzat Erte <berte@netbsd.org> */
+
+#ifndef __FFS_H__
+#define __FFS_H__
+
+#include <linux/types.h>
+
+struct blk_desc;
+struct disk_partition;
+struct fs_dir_stream;
+struct fs_dirent;
+
+int ffs_probe(struct blk_desc *blk, struct disk_partition *part);
+void ffs_close(void);
+int ffs_exists(const char *path);
+int ffs_size(const char *path, loff_t *size);
+int ffs_read(const char *path, void *buf, loff_t offset, loff_t len,
+	     loff_t *actual);
+int ffs_opendir(const char *path, struct fs_dir_stream **stream);
+int ffs_readdir(struct fs_dir_stream *stream, struct fs_dirent **entry);
+void ffs_closedir(struct fs_dir_stream *stream);
+
+#endif
diff --git a/include/fs.h b/include/fs.h
index 8afc81c0017..27e38f33bcc 100644
--- a/include/fs.h
+++ b/include/fs.h
@@ -20,6 +20,7 @@ struct cmd_tbl;
 #define FS_TYPE_SEMIHOSTING 8
 #define FS_TYPE_EXFAT   9
 #define FS_TYPE_9P      10
+#define FS_TYPE_FFS     11
 
 struct blk_desc;
 

-- 
2.56.1

