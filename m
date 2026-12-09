Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBD7606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j0c905wn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw+HwE6l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70EDC81E9E;
	Wed,  9 Dec 2026 22:39:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IyWUGM18nDcE; Wed,  9 Dec 2026 22:39:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61FE181EA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796855969;
	b=RJcXEynVmtt1S9wzxznOC6CdCjX0hSRhGht0TpUjNWSlFu0XzKCro6YgBu1pbcKssN+7
	 EUgfQZsoyWOVqTVV/ho6kPPuJ3/wtIe75fQ5PExDpOGt2I9Q4uZ2KhW9noe46qjGRl1Pq
	 qqJHW67MYxY9x84yf0E49N8Z9pJ94O6dOS7dzzSOBrwN1LB7HpYjNiAdqIfrbJ5nnCfu6
	 J/p9OQ4yA5nn2wCbh8/jeKVkudwl3mtkHPi609QvS8hQCi8FLa6c5r5sZC0RJulXQiBDV
	 5lp5fSyN86BP0I1G6NSDg0xaDbr81wjbEoG7Aw5UiYSrkQ/ZUl9RJbEXjqRR182XMOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796855969;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YUQ3tg5wZGAcVJiSFa+lMHGg+zpvSCnKKxDWXJYZ0NA=;
	b=PZ2/gOtja+mmL9cglanx2v4Hijn8mD7N3RAjR2O8dRSfEohkahy3gknVm4LMWNPbCwu4
	 9qRDGGA1zw7gKLxjP8+Y+9jqH84Pv4qhrTh1VgSOqZ47Mmj0Yd7utMkpGAIX9DBMTIomP
	 vLCDNRpmxdahVLC1Kxwj6rpMx0E7zP9ETc41z7beVYMVoBRMnk2tXdnoBUIyZVDnbLohE
	 C2Y0rpah0Kwdw0L9aQ2S6Yztcd/clP6kYCxNjyvm+O2azbCF30qMNVAvE46TI67YZImzp
	 1VeCkOT3L4rBtmPNEtl/cetyuuuVu5ScIn0mdWZL32Dt2ZI6x4+0y2vV7OxgdAE3DOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796855969;
	bh=YUQ3tg5wZGAcVJiSFa+lMHGg+zpvSCnKKxDWXJYZ0NA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j0c905wnh3IUIIsazmtJezWW7rvdQ8KCQPKS9JLejlu78w9R4iR5MEXSA4c4jN/KX
	 sMYwM5zj8mYx12BEmSIYc7cAENmB6vDAUYRsXrcGyvR2eB8JnGgq5kldvZiBhevLHi
	 d+r0ExdRjuGnxMSqr2Jj1XHs3AtpvLYAE2fzgoa6MLt/SkYr1ae69Hfac4MhITZAdy
	 zFDGKyFeW4vLzNcmRKACUXi13NttXa3R+a3QSZYF2/lT4Den1I8fRZUowCu1CxVA3U
	 FTZgfSMQ19UC4f++tffFqBk/20eQsR2Q0BTetv1+lmUZMVQ4KhUabi73V/yh6+rMVT
	 2GsDEtISqFB/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61FE181EA1;
	Wed,  9 Dec 2026 22:39:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B0CD8426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9640F40C05
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BZDekn4hJL1 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 22:39:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5999C40CDA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Kw+HwE6l
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5999C40CDA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:25 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so433675e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 14:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796855963; x=1797460763;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YUQ3tg5wZGAcVJiSFa+lMHGg+zpvSCnKKxDWXJYZ0NA=;
 b=Kw+HwE6lbr2n1YGbnixkKWqL9ScMCMpNTqvLZbcpQ5XUaXYUaTI7w/TeoZm2QE9Xg4
 DhsEYqQIC3ofrwyRzzmCtei16O61Kx6GIUUqcQqq1qwAcr++Td8hviukNRaHdSWQCKuA
 2riXt5FT4WRj+BOvd+3I0xYl7GhOzi5N3vfPj55aNznzilbi2F285vTl4AWHIMB/kl2m
 Z+VczhFtRh79fNcqMOklJ207W3gol6MIIg3XA03W8kU9+ohwel5TjW6QVIMCRR8pLJRc
 8W81kap4hhKdOrJur2d812jt76cTFHDmOEEysMeTKZyIPB1m11soMFLyL8ySgGdlt54X
 D88w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796855963; x=1797460763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YUQ3tg5wZGAcVJiSFa+lMHGg+zpvSCnKKxDWXJYZ0NA=;
 b=ARsRTF5ROYkljuoJCsaKvTwfx05vS5Fh29qI2s7s8NolpY9hukwAY7lpd61xMgkqno
 LKpbvXocNgurimeUQ0qPFeMezUlxsgo9s9c6nJmHlHdavMC6FP3b3heIQPZpApZ8jdKW
 fEDPmiSHNVG62v+TCqR/95wbWQFW48AUD22uC5gaDdIjLg/aZxet4GKWgiFWjSkYTxon
 ay4BULz/iki9+4b4Oxx6MTFmrxoDfT3dOzboM9wdhUEi80Gnr0Fl+ylC+yCamrg+bJgR
 PRVg1DY9qbVWnyCtceR6gpfBCdRN8MJRFtL46/g9WZL5ZlLX7azd6GJtz+mFYDiogRCr
 sKbg==
X-Forwarded-Encrypted: i=1;
 AL+hErHIsnc6ciGy7ZmEByQiQSIZmLM6Xp6uqqySd6CqSaW3MLCprdixq6M4IxyduvYwItjOHE7XWYM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8IYncg4semWjfOj87EoEgg8gWAYmX+NRtTfQvP8mPV6Dq0iLLA
 VpIAgFgjDzzQXxfFXGRvmyNx8gtQASHt7vl9w4mV60MaaO/A73qgIBVwg2d121yUDhM=
X-Gm-Gg: AZFdTZenbSuBJS6uGYGsU+ZXXwK6kv+AYnToBmEdDDilfGJlO3ABnGYkoaC0aWlaLZ9
 1IJcbH832qOYZ0Ir/Rk2zQ8V1dk3BQ6nuzYiqo0GRzyvPBfxGYf03XhwHAPM3VlvEPaxH/RNevI
 6CiLZeLWGc3f47cUaHTw5ChOfjqdIW4w6sGoTeT9mvAT1GLUoNnbINTRboxXCegfWOc25s9D7FD
 2la9ezVDg0fUm9WLIIt+04kzOxH0pRu+Uv5dQo9qu4nZ0EZg8DoA+UDJCRoWBIKKcsVx+kaHSlF
 GuMsWi0FcCHOJwYAlbXIeOLzo+yJGdyOYEKMjH1ZgaTYwb8R7U2Ez2l/InBVBeh+WHhDsQtyD6l
 hJ7XOzepNdBkb0BXXomCcg+Ol8XFx9etRhNHzXBDDhHPf2jjnSJ5uDhuVT4aWjx1MWy+IEE2rxA
 L8IiFwHH/mtwFCT5859QvuxM18LX9txFMbkfqArMhgwdw/MltZiC+Fi1eV2HcD/u9dbbCUcRofk
 miIl1ggZE6WTx7Nf/X0cwJcpbjKc063GbXnR4vrFGZJV2eGhk389VNUp1eBCCmxzfvi1sXDGGPr
 8NUn1RArJRveN27rAcjfVIpx6dj4LlepzysfVRFsFehZPoloQzx5dPxNALaYizS1kmchyjfSwM1
 Rc1eoUtiBUqaHM1DSmVhHn5X2elNRAoPXrQdlEg1e0Pfb
X-Received: by 2002:a05:600c:8107:b0:4bc:1bc5:6d79 with SMTP id
 5b1f17b1804b1-4bc1bc57149mr2609005e9.18.1796855963059; 
 Wed, 09 Dec 2026 14:39:23 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad3975asm7510175e9.3.2026.12.09.14.39.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 14:39:22 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 2/2] fs/squashfs: Fix reading on big-endian systems
Date: Thu, 10 Dec 2026 00:39:15 +0200
Message-ID: <20261209223915.33811-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
References: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Squashfs stores its metadata in little-endian byte order. U-Boot reads
the headers of the inode and directory table blocks, the directory
headers and entries, the fragment table entries and the data block
sizes in host byte order, so on a big-endian system it cannot list a
directory or read a file.

Convert them to host byte order where they are used, as is already done
for the super block and the inodes, and mark the on-disk fields as
little-endian.

Fixes: c51006130370 ("fs/squashfs: new filesystem")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Changes in v2:
- The fragment size passed to the decompressor is now fixed in patch 1,
  so this patch no longer changes that line

 fs/squashfs/sqfs.c            | 51 ++++++++++++++++++++---------------
 fs/squashfs/sqfs_filesystem.h | 28 +++++++++----------
 fs/squashfs/sqfs_inode.c      |  2 +-
 3 files changed, 44 insertions(+), 37 deletions(-)

diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
index 930f15ef0c2..989d389aed5 100644
--- a/fs/squashfs/sqfs.c
+++ b/fs/squashfs/sqfs.c
@@ -249,7 +249,7 @@ static int sqfs_frag_lookup(u32 inode_fragment_index,
 	}
 
 	*e = entries[offset];
-	ret = SQFS_COMPRESSED_BLOCK(e->size);
+	ret = SQFS_COMPRESSED_BLOCK(le32_to_cpu(e->size));
 
 out:
 	free(entries);
@@ -557,7 +557,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 	/* Initialize squashfs_dir_stream members */
 	dirs->table += SQFS_DIR_HEADER_SIZE;
 	dirs->size = get_unaligned_le16(&dir->file_size) - SQFS_DIR_HEADER_SIZE;
-	dirs->entry_count = dirs->dir_header->count + 1;
+	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 
 	/* No path given -> root directory */
 	if (!strcmp(token_list[0], "/")) {
@@ -588,8 +588,8 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 		}
 
 		/* Redefine inode as the found token */
-		new_inode_number = dirs->entry->inode_offset +
-			dirs->dir_header->inode_number;
+		new_inode_number = (s16)le16_to_cpu(dirs->entry->inode_offset) +
+			le32_to_cpu(dirs->dir_header->inode_number);
 
 		/* Get reference to inode in the inode table */
 		table = sqfs_find_inode(dirs->inode_table,
@@ -696,7 +696,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 
 		dirs->table += SQFS_DIR_HEADER_SIZE;
 		dirs->size = get_unaligned_le16(&dir->file_size);
-		dirs->entry_count = dirs->dir_header->count + 1;
+		dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 		dirs->size -= SQFS_DIR_HEADER_SIZE;
 		free(dirs->entry);
 		dirs->entry = NULL;
@@ -1065,7 +1065,7 @@ static int sqfs_opendir_nest(const char *filename, struct fs_dir_stream **dirsp)
 
 	/* Setup directory header */
 	memcpy(dirs->dir_header, dirs->table, SQFS_DIR_HEADER_SIZE);
-	dirs->entry_count = dirs->dir_header->count + 1;
+	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 	dirs->size -= SQFS_DIR_HEADER_SIZE;
 
 	/* Setup entry */
@@ -1135,7 +1135,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 			/* Read follow-up (emitted) dir. header */
 			memcpy(dirs->dir_header, dirs->table,
 			       SQFS_DIR_HEADER_SIZE);
-			dirs->entry_count = dirs->dir_header->count + 1;
+			dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 			ret = sqfs_read_entry(&dirs->entry, dirs->table +
 					      SQFS_DIR_HEADER_SIZE);
 			if (ret)
@@ -1149,7 +1149,8 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 			return -SQFS_STOP_READDIR;
 	}
 
-	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
+	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
+		(s16)le16_to_cpu(dirs->entry->inode_offset);
 	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
 			       i_number, sblk->inodes, sblk->block_size);
 	if (!ipos)
@@ -1158,7 +1159,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 	base = (struct squashfs_base_inode *)ipos;
 
 	/* Set entry type and size */
-	switch (dirs->entry->type) {
+	switch (le16_to_cpu(dirs->entry->type)) {
 	case SQFS_DIR_TYPE:
 	case SQFS_LDIR_TYPE:
 		dent->type = FS_DT_DIR;
@@ -1198,11 +1199,12 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 	}
 
 	/* Set entry name (capped at FS_DIRENT_NAME_LEN which is a U-Boot limitation) */
-	name_size = min_t(u16, dirs->entry->name_size + 1, FS_DIRENT_NAME_LEN - 1);
+	name_size = min_t(u16, le16_to_cpu(dirs->entry->name_size) + 1,
+			  FS_DIRENT_NAME_LEN - 1);
 	strncpy(dent->name, dirs->entry->name, name_size);
 	dent->name[name_size] = '\0';
 
-	offset = dirs->entry->name_size + 1 + SQFS_ENTRY_BASE_LENGTH;
+	offset = le16_to_cpu(dirs->entry->name_size) + 1 + SQFS_ENTRY_BASE_LENGTH;
 	dirs->entry_count--;
 
 	/* Decrement size to be read */
@@ -1401,7 +1403,8 @@ static int sqfs_get_regfile_info(struct squashfs_reg_inode *reg,
 		if (ret < 0)
 			return -EINVAL;
 		finfo->comp = ret;
-		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
+		if (le32_to_cpu(fentry->size) < 1 ||
+		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
 			return -EINVAL;
 	} else {
 		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
@@ -1439,7 +1442,8 @@ static int sqfs_get_lregfile_info(struct squashfs_lreg_inode *lreg,
 		if (ret < 0)
 			return -EINVAL;
 		finfo->comp = ret;
-		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
+		if (le32_to_cpu(fentry->size) < 1 ||
+		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
 			return -EINVAL;
 	} else {
 		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
@@ -1512,7 +1516,8 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		goto out;
 	}
 
-	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
+	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
+		(s16)le16_to_cpu(dirs->entry->inode_offset);
 	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
 			       i_number, sblk->inodes, sblk->block_size);
 	if (!ipos) {
@@ -1609,13 +1614,13 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		char *data_buffer;
 
 		start = lldiv(data_offset, ctxt.cur_dev->blksz);
-		table_size = SQFS_BLOCK_SIZE(finfo.blk_sizes[j]);
+		table_size = SQFS_BLOCK_SIZE(le32_to_cpu(finfo.blk_sizes[j]));
 		table_offset = data_offset - (start * ctxt.cur_dev->blksz);
 		n_blks = DIV_ROUND_UP(table_size + table_offset,
 				      ctxt.cur_dev->blksz);
 
 		/* Don't load any data for sparse blocks */
-		if (finfo.blk_sizes[j] == 0) {
+		if (le32_to_cpu(finfo.blk_sizes[j]) == 0) {
 			n_blks = 0;
 			table_offset = 0;
 			data_buffer = NULL;
@@ -1643,14 +1648,14 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		}
 
 		/* Load the data */
-		if (finfo.blk_sizes[j] == 0) {
+		if (le32_to_cpu(finfo.blk_sizes[j]) == 0) {
 			/* This is a sparse block */
 			sparse_size = get_unaligned_le32(&sblk->block_size);
 			if ((*actread + sparse_size) > len)
 				sparse_size = len - *actread;
 			memset(buf + *actread, 0, sparse_size);
 			*actread += sparse_size;
-		} else if (SQFS_COMPRESSED_BLOCK(finfo.blk_sizes[j])) {
+		} else if (SQFS_COMPRESSED_BLOCK(le32_to_cpu(finfo.blk_sizes[j]))) {
 			dest_len = get_unaligned_le32(&sblk->block_size);
 			ret = sqfs_decompress(&ctxt, datablock, &dest_len,
 					      data, table_size);
@@ -1682,9 +1687,10 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		goto out;
 	}
 
-	start = lldiv(frag_entry.start, ctxt.cur_dev->blksz);
-	table_size = SQFS_BLOCK_SIZE(frag_entry.size);
-	table_offset = frag_entry.start - (start * ctxt.cur_dev->blksz);
+	start = lldiv(le64_to_cpu(frag_entry.start), ctxt.cur_dev->blksz);
+	table_size = SQFS_BLOCK_SIZE(le32_to_cpu(frag_entry.size));
+	table_offset = le64_to_cpu(frag_entry.start) -
+		(start * ctxt.cur_dev->blksz);
 	n_blks = DIV_ROUND_UP(table_size + table_offset, ctxt.cur_dev->blksz);
 
 	if (__builtin_mul_overflow(n_blks, ctxt.cur_dev->blksz, &buf_size)) {
@@ -1818,7 +1824,8 @@ static int sqfs_size_nest(const char *filename, loff_t *size)
 		goto free_strings;
 	}
 
-	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
+	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
+		(s16)le16_to_cpu(dirs->entry->inode_offset);
 	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
 			       i_number, sblk->inodes, sblk->block_size);
 
diff --git a/fs/squashfs/sqfs_filesystem.h b/fs/squashfs/sqfs_filesystem.h
index 6c97b2c3a9c..1f9960f5abd 100644
--- a/fs/squashfs/sqfs_filesystem.h
+++ b/fs/squashfs/sqfs_filesystem.h
@@ -81,9 +81,9 @@ struct squashfs_ctxt {
 };
 
 struct squashfs_directory_index {
-	u32 index;
-	u32 start;
-	u32 size;
+	__le32 index;
+	__le32 start;
+	__le32 size;
 	char name[0];
 };
 
@@ -228,23 +228,23 @@ union squashfs_inode {
 };
 
 struct squashfs_directory_entry {
-	u16 offset;
-	s16 inode_offset;
-	u16 type;
-	u16 name_size;
+	__le16 offset;
+	__le16 inode_offset;
+	__le16 type;
+	__le16 name_size;
 	char name[0];
 };
 
 struct squashfs_directory_header {
-	u32 count;
-	u32 start;
-	u32 inode_number;
+	__le32 count;
+	__le32 start;
+	__le32 inode_number;
 };
 
 struct squashfs_fragment_block_entry {
-	u64 start;
-	u32 size;
-	u32 _unused;
+	__le64 start;
+	__le32 size;
+	__le32 _unused;
 };
 
 struct squashfs_dir_stream {
@@ -284,7 +284,7 @@ struct squashfs_file_info {
 	/* File size in bytes (uncompressed) */
 	size_t size;
 	/* Reference to list of data blocks's sizes */
-	u32 *blk_sizes;
+	__le32 *blk_sizes;
 	/* Offset into the fragment block */
 	u32 offset;
 	/* Offset in which the data blocks begin */
diff --git a/fs/squashfs/sqfs_inode.c b/fs/squashfs/sqfs_inode.c
index 20085f8912b..4cb9205efb5 100644
--- a/fs/squashfs/sqfs_inode.c
+++ b/fs/squashfs/sqfs_inode.c
@@ -227,7 +227,7 @@ int sqfs_read_metablock(unsigned char *file_mapping, int offset,
 		return -EFAULT;
 	data = file_mapping + offset;
 
-	header = get_unaligned((u16 *)data);
+	header = get_unaligned_le16(data);
 	if (!header)
 		return -EINVAL;
 
-- 
2.54.0 (Apple Git-157)

