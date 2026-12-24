Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CD7606A693
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 00:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x8G8YhcA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkiX2u3t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E13140C82;
	Thu, 24 Dec 2026 00:23:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wuvuw5WyhGyj; Thu, 24 Dec 2026 00:23:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A79E40B2D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798071799;
	b=bIGtMibxHulcbpd4omW2MmYmKhtL3HBG6xrax86it8bsNmWobgpkErQTcfGMtGBCOPAx
	 gRdfSoX648fwLrXPDEwOWm5RIGKnQSakTd/aXCKqOJ6o9y16qHVIg3UtS5O2Sba73gnUH
	 19LYWqTM91waM9TAjCqJuyWkETkktny3i2SDkNVnTOSX6JkrwR5IlzTvj7IVTuBnvII8n
	 yaObiLcJSfzmBmPIoeTUFOdIAUx7Qhz6H77xQWOq/o4X7ZIDGYcR7BXRbk8bkIl2HRTW2
	 MOzC1VrYe7m4jvoH1Qb0bSwPf2AuuEtQCU1pQPTAS6p/nlFeSElv6N0CE3FSk03k+dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798071799;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Av1hMOPwbwYHeiQwNCWVO6kJU/ziCsooDPGzug3vxdA=;
	b=K8Q/kfB/5Q6PaMIGj3MnWKB6iuV+M7gBWTUXqzqCF8X730qcOVTQL24MTTz1n8P1F/D0
	 drd9ENXQpVwbWItwYBi/H02mJk2nx9XhdHlKnTwhDwRiK7X8t2KWE3e+X9d6zrUONUO2J
	 3y7t3KYKyezaVgH2Y9ifaBVbLeKCmPaVZoCehuQDtLAXmYKKHab3luCTbwPoxrHLfrMIv
	 yODTmEUz3bZW5jshNMzuiS+NnYjI3ceHydmtSRU2IYooq09FZYv3oTCcAIE9feIOrr7qr
	 cZXSqr4eUUFNTnb2sWXWYl18+7+qLmxI3iYRZL+qDJaECsBqXscFC2Xc2z/8Vd8PvSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798071799;
	bh=Av1hMOPwbwYHeiQwNCWVO6kJU/ziCsooDPGzug3vxdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x8G8YhcAYndPf17L+tWJ/nZwRigRcjAyKPvzG8JePaR593iEJvRDMzslnucCVlLfB
	 peg0DqdrhDXW1BzWSKA6Bu6n24sJcVzGUUH5o9z1zAPRssX52AkNM7tsJ6QS20mVzg
	 Nnf6QFJqpcqIFBgi5tCLr07eFBMzWBESuA5wO/H1Smp9XDVLibxkFTfzPX70Qj+3vb
	 WgNyodNWb5F4cvD41pQvxZplm8GQMlAAivWSDBVx7uuH1JIzTdbnoI/5nwqFyXmB3w
	 4+FsLCCiKCBtf6yLw38FMC9HgqoZNkaUcgHCYgPLLunj5rihQ7ElUVn88iFgI4GPgo
	 YAAGG4frWF1RA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A79E40B2D;
	Thu, 24 Dec 2026 00:23:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 92C312A8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 84A5B80F7B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8w0rbyQoxG-W for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 00:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4EAAB80F81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YkiX2u3t
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4EAAB80F81
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:12 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so1800662f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798071791; x=1798676591;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Av1hMOPwbwYHeiQwNCWVO6kJU/ziCsooDPGzug3vxdA=;
 b=YkiX2u3t3z+JVaJ6JXq5Z6SweKBEm1PKvXjcvU484bVU6eSL0BVTOZbeIuRHvkdNEW
 ezXlzPwoAaIEC0FAEboyiUMTR499fHauIx5KgSFiqs3sGvRfG+MZjNBDoZabZGJke+lN
 Z19SeE5utupWe/Apezi0OXV+CvDzOdFb9LoznRInP0vHl1AhC8gpOf466sj+YzBceznL
 rYYUQkUx9xsm+B+QmZT+JzlpYbUcpjoTJYty+X4lTRXD8sdVVbQFotBuvMfcS7Yyc1i9
 6Vni1Un+6AnMd74u11y6fTU8VnfsZjj3fBysBJG5xtVFScqG/zifFImWqw2qd1C83xQc
 J0sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798071791; x=1798676591;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Av1hMOPwbwYHeiQwNCWVO6kJU/ziCsooDPGzug3vxdA=;
 b=XCapeV/ZKsCWYns/r4Mj8Z8z+qc6CYbr7xsMghTFv1RFbWglZgH+618mqfv+EJFzMt
 qShqgeKpQQRf3jf44TfUzdKoRdUYxI4kZ14jMCl0bNjRnl4v2a/kPa3tX4lghfDhwMAt
 PdxoIPJTLBx01pB4JI7CLO2ylS4LWclGmQoHj9gwyyhV8mpnYcYtbNS+l9bAg2+4SEdL
 cdy1popK4MRaojJAin8wr+RR6Sa/eflcCW/87Z+udupxmgFoJIuGBgvokmM8ZTd23rk2
 W/rOHp1AR9MXYPPxRSlr5TK93U0ZNsRwxrECSgwWWtS/5ZP0y/CW91tKOeYuyIAaqelE
 VpsA==
X-Forwarded-Encrypted: i=1;
 AL+hErFH3b294nzfUmZx3dwHbIVx0QF4LwCgg2/0dJPgypsXMwjclFglzQnQ3Bb38szGlYwkb+ZUn9o=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGU1ZJ/V842MjRP8YHJxa0rVHQRzDu1awEV5qt2Pm3bNuOXkVua
 UJ5WCRxaypV2dmbDKgd1bhn2rc/LeAKPL+8smc42rc2sLh4oZUQ15q2+
X-Gm-Gg: AZFdTZf6ld0bOMeFSVeFZxbaU/iobnj5GcmoxuZnWmAb9aMbbSpr073ke10zQLlm0E8
 O8MeqoERznWzsCNm6LFHbQ+FKRWZP2iBHX3nE1sk2M907q4uF/ajkTxwk6k0jvFdNk7SpKwSyiT
 jj7axPmGxSvqSCg2gOXBthDqdXcVn1UiVJCP33Q0kiVNr4pfCBhOmP2pCveR5uOlWMIABs2QAue
 eq4q6hujH4qqIiKzQwNCD5oE81N/lFKEbzD0dam1ltL26nOcsuveiXE+c15aoCr/vT5+yqKeafO
 kkV6PaTTBjWCdhTatAf+tR6x8DKq4mSaayMmzte+qnX2FMEiPb2I8Z1irfv5Gru1Od20gWKGHrw
 DzLePsvqhpFt0HVFhqym0aV9kJMul8EaDbhMTo1QtgYWe20jKqE8vx7kjfnXydkc1EtXapGFgF4
 lGt10Af8tTFAzeW49KATqGNXvIcE1qRy0GELaS08Qd6X4/KUaUA2q0Nq5QWN0sMw4/et0pBqn9K
 5J8Q60YosRshSc9Tn0G3/HwNxvy1KIx7HlJpZq9pBm98TqE2isT+Pe0ayyNXKCOXN3vOfK8sBFg
 kEC1irw4w0iGSDfdqiDj4jTXzm6+XtFOxVNml/yux92R/Xsh5bOuSUlRGOWnaldLTmMEUYSmkv8
 3OHcL+6WBVkvyisN2k4NdPEXes3HdE6viSXwvpR5qB3dWSGsvl28enPAeXmAMScaOYSAFoyFIr2
 jIRCrs1as+j1xDqEVPbIRug6D74SeY2lTQSeKJ89xuMdEhLNrC+QwnNVyYdfpdEpjW6vtLpZeKO
 44=
X-Received: by 2002:adf:ffc4:0:b0:4ef:f877:a9cf with SMTP id
 ffacd0b85a97d-4eff877a9ebmr12991919f8f.27.1798071790842; 
 Wed, 23 Dec 2026 16:23:10 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee7bsm13861880f8f.8.2026.12.23.16.23.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 16:23:10 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v3 2/2] fs/squashfs: Fix reading on big-endian systems
Date: Thu, 24 Dec 2026 01:23:08 +0100
Message-ID: <20261224002308.90295-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224002308.90295-1-pepe.schlehofer@gmail.com>
References: <20261224002308.90295-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Reviewed-by: Richard Genoud <richard.genoud@bootlin.com>
---
Changes in v3:
- Rebased on next, conflict in sqfs_read_nest()
- Added Reviewed-by from Richard

Changes in v2:
- The fragment size passed to the decompressor is now fixed in patch 1,
  so this patch no longer changes that line

 fs/squashfs/sqfs.c            | 51 ++++++++++++++++++++---------------
 fs/squashfs/sqfs_filesystem.h | 28 +++++++++----------
 fs/squashfs/sqfs_inode.c      |  2 +-
 3 files changed, 44 insertions(+), 37 deletions(-)

diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
index 59ab9e0c1f9..97ad46fc309 100644
--- a/fs/squashfs/sqfs.c
+++ b/fs/squashfs/sqfs.c
@@ -249,7 +249,7 @@ static int sqfs_frag_lookup(u32 inode_fragment_index,
 	}
 
 	*e = entries[offset];
-	ret = SQFS_COMPRESSED_BLOCK(e->size);
+	ret = SQFS_COMPRESSED_BLOCK(le32_to_cpu(e->size));
 
 out:
 	free(entries);
@@ -566,7 +566,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 	/* Initialize squashfs_dir_stream members */
 	dirs->table += SQFS_DIR_HEADER_SIZE;
 	dirs->size = get_unaligned_le16(&dir->file_size) - SQFS_DIR_HEADER_SIZE;
-	dirs->entry_count = dirs->dir_header->count + 1;
+	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 
 	/* No path given -> root directory */
 	if (!strcmp(token_list[0], "/")) {
@@ -597,8 +597,8 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 		}
 
 		/* Redefine inode as the found token */
-		new_inode_number = dirs->entry->inode_offset +
-			dirs->dir_header->inode_number;
+		new_inode_number = (s16)le16_to_cpu(dirs->entry->inode_offset) +
+			le32_to_cpu(dirs->dir_header->inode_number);
 
 		/* Get reference to inode in the inode table */
 		table = sqfs_find_inode(dirs->inode_table,
@@ -705,7 +705,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
 
 		dirs->table += SQFS_DIR_HEADER_SIZE;
 		dirs->size = get_unaligned_le16(&dir->file_size);
-		dirs->entry_count = dirs->dir_header->count + 1;
+		dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 		dirs->size -= SQFS_DIR_HEADER_SIZE;
 		free(dirs->entry);
 		dirs->entry = NULL;
@@ -1074,7 +1074,7 @@ static int sqfs_opendir_nest(const char *filename, struct fs_dir_stream **dirsp)
 
 	/* Setup directory header */
 	memcpy(dirs->dir_header, dirs->table, SQFS_DIR_HEADER_SIZE);
-	dirs->entry_count = dirs->dir_header->count + 1;
+	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 	dirs->size -= SQFS_DIR_HEADER_SIZE;
 
 	/* Setup entry */
@@ -1144,7 +1144,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 			/* Read follow-up (emitted) dir. header */
 			memcpy(dirs->dir_header, dirs->table,
 			       SQFS_DIR_HEADER_SIZE);
-			dirs->entry_count = dirs->dir_header->count + 1;
+			dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
 			ret = sqfs_read_entry(&dirs->entry, dirs->table +
 					      SQFS_DIR_HEADER_SIZE);
 			if (ret)
@@ -1158,7 +1158,8 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 			return -SQFS_STOP_READDIR;
 	}
 
-	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
+	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
+		(s16)le16_to_cpu(dirs->entry->inode_offset);
 	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
 			       i_number, sblk->inodes, sblk->block_size);
 	if (!ipos)
@@ -1167,7 +1168,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
 	base = (struct squashfs_base_inode *)ipos;
 
 	/* Set entry type and size */
-	switch (dirs->entry->type) {
+	switch (le16_to_cpu(dirs->entry->type)) {
 	case SQFS_DIR_TYPE:
 	case SQFS_LDIR_TYPE:
 		dent->type = FS_DT_DIR;
@@ -1207,11 +1208,12 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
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
@@ -1410,7 +1412,8 @@ static int sqfs_get_regfile_info(struct squashfs_reg_inode *reg,
 		if (ret < 0)
 			return -EINVAL;
 		finfo->comp = ret;
-		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
+		if (le32_to_cpu(fentry->size) < 1 ||
+		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
 			return -EINVAL;
 	} else {
 		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
@@ -1448,7 +1451,8 @@ static int sqfs_get_lregfile_info(struct squashfs_lreg_inode *lreg,
 		if (ret < 0)
 			return -EINVAL;
 		finfo->comp = ret;
-		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
+		if (le32_to_cpu(fentry->size) < 1 ||
+		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
 			return -EINVAL;
 	} else {
 		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
@@ -1521,7 +1525,8 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		goto out;
 	}
 
-	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
+	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
+		(s16)le16_to_cpu(dirs->entry->inode_offset);
 	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
 			       i_number, sblk->inodes, sblk->block_size);
 	if (!ipos) {
@@ -1618,13 +1623,13 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		char *data_buffer;
 
 		start = lldiv(data_offset, ctxt.cur_dev->blksz);
-		table_size = SQFS_BLOCK_SIZE(finfo.blk_sizes[j]);
+		table_size = SQFS_BLOCK_SIZE(le32_to_cpu(finfo.blk_sizes[j]));
 		table_offset = data_offset - (start * ctxt.cur_dev->blksz);
 		n_blks = DIV_ROUND_UP_ULL(table_size + table_offset,
 					  ctxt.cur_dev->blksz);
 
 		/* Don't load any data for sparse blocks */
-		if (finfo.blk_sizes[j] == 0) {
+		if (le32_to_cpu(finfo.blk_sizes[j]) == 0) {
 			n_blks = 0;
 			table_offset = 0;
 			data_buffer = NULL;
@@ -1652,14 +1657,14 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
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
@@ -1691,9 +1696,10 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 		goto out;
 	}
 
-	start = lldiv(frag_entry.start, ctxt.cur_dev->blksz);
-	table_size = SQFS_BLOCK_SIZE(frag_entry.size);
-	table_offset = frag_entry.start - (start * ctxt.cur_dev->blksz);
+	start = lldiv(le64_to_cpu(frag_entry.start), ctxt.cur_dev->blksz);
+	table_size = SQFS_BLOCK_SIZE(le32_to_cpu(frag_entry.size));
+	table_offset = le64_to_cpu(frag_entry.start) -
+		(start * ctxt.cur_dev->blksz);
 	n_blks = DIV_ROUND_UP_ULL(table_size + table_offset,
 				  ctxt.cur_dev->blksz);
 
@@ -1828,7 +1834,8 @@ static int sqfs_size_nest(const char *filename, loff_t *size)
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
index d43277f06e7..6383871a7d7 100644
--- a/fs/squashfs/sqfs_inode.c
+++ b/fs/squashfs/sqfs_inode.c
@@ -228,7 +228,7 @@ int sqfs_read_metablock(unsigned char *file_mapping, int offset,
 		return -EFAULT;
 	data = file_mapping + offset;
 
-	header = get_unaligned((u16 *)data);
+	header = get_unaligned_le16(data);
 	if (!header)
 		return -EINVAL;
 
-- 
2.54.0 (Apple Git-157)

