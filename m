Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E6B606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gG+bnEAB;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=miJDtDVq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69DC9405A5;
	Tue,  8 Dec 2026 09:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UoOP_56lsFnm; Tue,  8 Dec 2026 09:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 12D9240441
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796723978;
	b=duwATiLFlzem7FLx27kW/hW/gkkacuBBwG2ElMTdhEs96Pz0rgHSU+ru1stN4TcWVxyL
	 4ha0Pqr7ZSh5++0D5HeEEz6hnC4tTl+6jRmZYK1PJVVyNMZpv8OofY/9ut6rYBIEqc0w3
	 dFcjc/hr4GKCdMPiqnPyMQkxRNsspxiX70d6/gjPWnnjy4j7KnRW/8JOuTXrqQNu9uqxh
	 zp0PVVDF6mNAIQgnau5siPCYOVFag9rp19z+mSNgIw16BZtBz1EZ+HPDmeqV7WPlrsOaM
	 dH32YN7GcH1gZDGKMnCHmcV6zk0e2znKQsobWOQikMw8qaAP8msDnUXK9/scHnZHIPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796723978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yzT2esQu2Xg0dbemAi1Jys3cP1syDg+8Yx9dPfWUJeg=;
	b=eWk0KCaUvcB1yZsCJPfKB6XX8ojorFTlStX69QYmzIbdoG0dmPkt0WHMFixMnv7bHxVa
	 d7BvDMh/aru2DgXVfB8Q20gXeDNqlfu/zmpehJi7LzbXA+0OZv+SprQvBcDRD34i3jv4F
	 Oobb4SI3PWIngRcJtZZhitntEl3wGNz/HpLSAqwnKgRuLL3XxcNVelPAVfNt6pZgHCXIR
	 Bpq8fM1opih3dSH6oeQMAnMufukgecGzEKE0TGDmxw9XT5FFB9CJHMoiNz2Q086Vc5rey
	 VQofl3wofqOGoTZ4mK4mzqDTIUIWkscpq7bviTAsNIetipQYbUxqzo+I1y0WW8uw+7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796723978;
	bh=yzT2esQu2Xg0dbemAi1Jys3cP1syDg+8Yx9dPfWUJeg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gG+bnEABs2lnRmPmzckuIaUhraAWD8+TJa3+xZQPjNdZBWf4zokoVRD6cx0XxnNdZ
	 pNZf1b5lBHRRG65jPZyXQY4R3iVbww5f0PrzP7WeDGLEn3ZS1kLAyZv0bFQ5Gf7AJY
	 3ZopxpngjJGfFUlBF4cFlwoDGYFvuAI6l/EtYQnzhPkb/tVmixZ+q3CcptyX2hDQCM
	 C5yANpKbmguh9roX3D2lmWFfQpdze+qm/xCUuX/mbQ7iQNIxgwAI+ZAyK3ltJB7Pm+
	 0mSWjKpTydA6IqKM+xtQ4+a/BO0oeMPUIFPMnyMElsBvh8waT9EH5pMYm13SBF79Vf
	 FVdlhARH2Pe6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12D9240441;
	Tue,  8 Dec 2026 09:59:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFFB51BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9545F605EF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dGOfF_tpQ_he for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4B7C605EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=miJDtDVq
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4B7C605EC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:59:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id CD8261A19B4;
 Tue,  8 Dec 2026 09:59:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A2EC860259;
 Tue,  8 Dec 2026 09:59:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9013E11EA0C52; Tue, 08 Dec 2026 10:59:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796723970; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=yzT2esQu2Xg0dbemAi1Jys3cP1syDg+8Yx9dPfWUJeg=;
 b=miJDtDVqYHEHejA42yvPIspsePmjW4OJlaVhvzdr8WgPNYDz7OtYrKQqyBH/t+wcSmCVnf
 RTwrEKVhGkvEz5LmYAIx5o0wAZwhR5EQcWWVakUK61XBrHKCteiwBTFD8eI/ZPXLQhb4PX
 ih6yJj/BGs/1XIwS3BPs0r+HUD6T3a4oN0KIPd3HNACFoelQ9GnZXTFHkZwfEgOuSwU8WP
 PNWAaPbHqeMazPutGDaaYWsWJLwDzf6zu5rqVvKTdBtSWGvRnksgXLYkJ/N0oABGy3qs0t
 IBZG9AwLAAdCxXYOq5OBRnaTe7HAIhP5Jbhr2wlCY7/4D5U8pWA7B1X2PZeygg==
Message-ID: <86caa27e-68c0-4432-a232-e017367650b9@bootlin.com>
Date: Tue, 8 Dec 2026 10:59:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs/squashfs: Fix reading on big-endian systems
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
References: <20261125095537.37979-1-pepe.schlehofer@gmail.com>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <20261125095537.37979-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 25/11/2026 à 10:55, Josef Schlehofer a écrit :
> Squashfs stores its metadata in little-endian byte order. U-Boot reads
> the headers of the inode and directory table blocks, the directory
> headers and entries, the fragment table entries and the data block
> sizes in host byte order, so on a big-endian system it cannot list a
> directory or read a file.
> 
> Convert them to host byte order where they are used, as is already done
> for the super block and the inodes, and mark the on-disk fields as
> little-endian.
> 
> Fixes: c51006130370 ("fs/squashfs: new filesystem")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
> Tested on qemu-ppce500 and qemu_arm with a gzip and an uncompressed
> image holding a directory of 600 entries, small files in a fragment
> block, a sparse file, a hard link and a symlink. ls, size and load now
> match the host on both. Before, they all failed on qemu-ppce500. On
> qemu_arm the code generated for fs/squashfs does not change.
> 
>   fs/squashfs/sqfs.c            | 53 ++++++++++++++++++++---------------
>   fs/squashfs/sqfs_filesystem.h | 28 +++++++++---------
>   fs/squashfs/sqfs_inode.c      |  2 +-
>   3 files changed, 45 insertions(+), 38 deletions(-)
> 
> diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
> index 2092e3c1c71..49430f7edfb 100644
> --- a/fs/squashfs/sqfs.c
> +++ b/fs/squashfs/sqfs.c
> @@ -249,7 +249,7 @@ static int sqfs_frag_lookup(u32 inode_fragment_index,
>   	}
>   
>   	*e = entries[offset];
> -	ret = SQFS_COMPRESSED_BLOCK(e->size);
> +	ret = SQFS_COMPRESSED_BLOCK(le32_to_cpu(e->size));
>   
>   out:
>   	free(entries);
> @@ -557,7 +557,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
>   	/* Initialize squashfs_dir_stream members */
>   	dirs->table += SQFS_DIR_HEADER_SIZE;
>   	dirs->size = get_unaligned_le16(&dir->file_size) - SQFS_DIR_HEADER_SIZE;
> -	dirs->entry_count = dirs->dir_header->count + 1;
> +	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
>   
>   	/* No path given -> root directory */
>   	if (!strcmp(token_list[0], "/")) {
> @@ -588,8 +588,8 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
>   		}
>   
>   		/* Redefine inode as the found token */
> -		new_inode_number = dirs->entry->inode_offset +
> -			dirs->dir_header->inode_number;
> +		new_inode_number = (s16)le16_to_cpu(dirs->entry->inode_offset) +
> +			le32_to_cpu(dirs->dir_header->inode_number);
>   
>   		/* Get reference to inode in the inode table */
>   		table = sqfs_find_inode(dirs->inode_table,
> @@ -696,7 +696,7 @@ static int sqfs_search_dir(struct squashfs_dir_stream *dirs, char **token_list,
>   
>   		dirs->table += SQFS_DIR_HEADER_SIZE;
>   		dirs->size = get_unaligned_le16(&dir->file_size);
> -		dirs->entry_count = dirs->dir_header->count + 1;
> +		dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
>   		dirs->size -= SQFS_DIR_HEADER_SIZE;
>   		free(dirs->entry);
>   		dirs->entry = NULL;
> @@ -1065,7 +1065,7 @@ static int sqfs_opendir_nest(const char *filename, struct fs_dir_stream **dirsp)
>   
>   	/* Setup directory header */
>   	memcpy(dirs->dir_header, dirs->table, SQFS_DIR_HEADER_SIZE);
> -	dirs->entry_count = dirs->dir_header->count + 1;
> +	dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
>   	dirs->size -= SQFS_DIR_HEADER_SIZE;
>   
>   	/* Setup entry */
> @@ -1135,7 +1135,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
>   			/* Read follow-up (emitted) dir. header */
>   			memcpy(dirs->dir_header, dirs->table,
>   			       SQFS_DIR_HEADER_SIZE);
> -			dirs->entry_count = dirs->dir_header->count + 1;
> +			dirs->entry_count = le32_to_cpu(dirs->dir_header->count) + 1;
>   			ret = sqfs_read_entry(&dirs->entry, dirs->table +
>   					      SQFS_DIR_HEADER_SIZE);
>   			if (ret)
> @@ -1149,7 +1149,8 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
>   			return -SQFS_STOP_READDIR;
>   	}
>   
> -	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
> +	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
> +		(s16)le16_to_cpu(dirs->entry->inode_offset);
>   	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
>   			       i_number, sblk->inodes, sblk->block_size);
>   	if (!ipos)
> @@ -1158,7 +1159,7 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
>   	base = (struct squashfs_base_inode *)ipos;
>   
>   	/* Set entry type and size */
> -	switch (dirs->entry->type) {
> +	switch (le16_to_cpu(dirs->entry->type)) {
>   	case SQFS_DIR_TYPE:
>   	case SQFS_LDIR_TYPE:
>   		dent->type = FS_DT_DIR;
> @@ -1198,11 +1199,12 @@ static int sqfs_readdir_nest(struct fs_dir_stream *fs_dirs, struct fs_dirent **d
>   	}
>   
>   	/* Set entry name (capped at FS_DIRENT_NAME_LEN which is a U-Boot limitation) */
> -	name_size = min_t(u16, dirs->entry->name_size + 1, FS_DIRENT_NAME_LEN - 1);
> +	name_size = min_t(u16, le16_to_cpu(dirs->entry->name_size) + 1,
> +			  FS_DIRENT_NAME_LEN - 1);
>   	strncpy(dent->name, dirs->entry->name, name_size);
>   	dent->name[name_size] = '\0';
>   
> -	offset = dirs->entry->name_size + 1 + SQFS_ENTRY_BASE_LENGTH;
> +	offset = le16_to_cpu(dirs->entry->name_size) + 1 + SQFS_ENTRY_BASE_LENGTH;
>   	dirs->entry_count--;
>   
>   	/* Decrement size to be read */
> @@ -1401,7 +1403,8 @@ static int sqfs_get_regfile_info(struct squashfs_reg_inode *reg,
>   		if (ret < 0)
>   			return -EINVAL;
>   		finfo->comp = ret;
> -		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
> +		if (le32_to_cpu(fentry->size) < 1 ||
> +		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
>   			return -EINVAL;
>   	} else {
>   		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
> @@ -1439,7 +1442,8 @@ static int sqfs_get_lregfile_info(struct squashfs_lreg_inode *lreg,
>   		if (ret < 0)
>   			return -EINVAL;
>   		finfo->comp = ret;
> -		if (fentry->size < 1 || fentry->start == 0x7FFFFFFF)
> +		if (le32_to_cpu(fentry->size) < 1 ||
> +		    le64_to_cpu(fentry->start) == 0x7FFFFFFF)
>   			return -EINVAL;
>   	} else {
>   		datablk_count = DIV_ROUND_UP(finfo->size, le32_to_cpu(blksz));
> @@ -1512,7 +1516,8 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   		goto out;
>   	}
>   
> -	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
> +	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
> +		(s16)le16_to_cpu(dirs->entry->inode_offset);
>   	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
>   			       i_number, sblk->inodes, sblk->block_size);
>   	if (!ipos) {
> @@ -1609,13 +1614,13 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   		char *data_buffer;
>   
>   		start = lldiv(data_offset, ctxt.cur_dev->blksz);
> -		table_size = SQFS_BLOCK_SIZE(finfo.blk_sizes[j]);
> +		table_size = SQFS_BLOCK_SIZE(le32_to_cpu(finfo.blk_sizes[j]));
>   		table_offset = data_offset - (start * ctxt.cur_dev->blksz);
>   		n_blks = DIV_ROUND_UP(table_size + table_offset,
>   				      ctxt.cur_dev->blksz);
>   
>   		/* Don't load any data for sparse blocks */
> -		if (finfo.blk_sizes[j] == 0) {
> +		if (le32_to_cpu(finfo.blk_sizes[j]) == 0) {
>   			n_blks = 0;
>   			table_offset = 0;
>   			data_buffer = NULL;
> @@ -1643,14 +1648,14 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   		}
>   
>   		/* Load the data */
> -		if (finfo.blk_sizes[j] == 0) {
> +		if (le32_to_cpu(finfo.blk_sizes[j]) == 0) {
>   			/* This is a sparse block */
>   			sparse_size = get_unaligned_le32(&sblk->block_size);
>   			if ((*actread + sparse_size) > len)
>   				sparse_size = len - *actread;
>   			memset(buf + *actread, 0, sparse_size);
>   			*actread += sparse_size;
> -		} else if (SQFS_COMPRESSED_BLOCK(finfo.blk_sizes[j])) {
> +		} else if (SQFS_COMPRESSED_BLOCK(le32_to_cpu(finfo.blk_sizes[j]))) {
>   			dest_len = get_unaligned_le32(&sblk->block_size);
>   			ret = sqfs_decompress(&ctxt, datablock, &dest_len,
>   					      data, table_size);
> @@ -1682,9 +1687,10 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   		goto out;
>   	}
>   
> -	start = lldiv(frag_entry.start, ctxt.cur_dev->blksz);
> -	table_size = SQFS_BLOCK_SIZE(frag_entry.size);
> -	table_offset = frag_entry.start - (start * ctxt.cur_dev->blksz);
> +	start = lldiv(le64_to_cpu(frag_entry.start), ctxt.cur_dev->blksz);
> +	table_size = SQFS_BLOCK_SIZE(le32_to_cpu(frag_entry.size));
> +	table_offset = le64_to_cpu(frag_entry.start) -
> +		(start * ctxt.cur_dev->blksz);
>   	n_blks = DIV_ROUND_UP(table_size + table_offset, ctxt.cur_dev->blksz);
>   
>   	if (__builtin_mul_overflow(n_blks, ctxt.cur_dev->blksz, &buf_size)) {
> @@ -1714,7 +1720,7 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   
>   		ret = sqfs_decompress(&ctxt, fragment_block, &dest_len,
>   				      (void *)fragment  + table_offset,
> -				      frag_entry.size);
> +				      le32_to_cpu(frag_entry.size));
While reading your patch, I came to realize that maybe using 
frag_entry.size here isn't right.
Shouldn't table_size be used instead?


Regards,
Richard

>   		if (ret) {
>   			free(fragment_block);
>   			goto out;
> @@ -1818,7 +1824,8 @@ static int sqfs_size_nest(const char *filename, loff_t *size)
>   		goto free_strings;
>   	}
>   
> -	i_number = dirs->dir_header->inode_number + dirs->entry->inode_offset;
> +	i_number = le32_to_cpu(dirs->dir_header->inode_number) +
> +		(s16)le16_to_cpu(dirs->entry->inode_offset);
>   	ipos = sqfs_find_inode(dirs->inode_table, dirs->inode_table_size,
>   			       i_number, sblk->inodes, sblk->block_size);
>   
> diff --git a/fs/squashfs/sqfs_filesystem.h b/fs/squashfs/sqfs_filesystem.h
> index 6c97b2c3a9c..1f9960f5abd 100644
> --- a/fs/squashfs/sqfs_filesystem.h
> +++ b/fs/squashfs/sqfs_filesystem.h
> @@ -81,9 +81,9 @@ struct squashfs_ctxt {
>   };
>   
>   struct squashfs_directory_index {
> -	u32 index;
> -	u32 start;
> -	u32 size;
> +	__le32 index;
> +	__le32 start;
> +	__le32 size;
>   	char name[0];
>   };
>   
> @@ -228,23 +228,23 @@ union squashfs_inode {
>   };
>   
>   struct squashfs_directory_entry {
> -	u16 offset;
> -	s16 inode_offset;
> -	u16 type;
> -	u16 name_size;
> +	__le16 offset;
> +	__le16 inode_offset;
> +	__le16 type;
> +	__le16 name_size;
>   	char name[0];
>   };
>   
>   struct squashfs_directory_header {
> -	u32 count;
> -	u32 start;
> -	u32 inode_number;
> +	__le32 count;
> +	__le32 start;
> +	__le32 inode_number;
>   };
>   
>   struct squashfs_fragment_block_entry {
> -	u64 start;
> -	u32 size;
> -	u32 _unused;
> +	__le64 start;
> +	__le32 size;
> +	__le32 _unused;
>   };
>   
>   struct squashfs_dir_stream {
> @@ -284,7 +284,7 @@ struct squashfs_file_info {
>   	/* File size in bytes (uncompressed) */
>   	size_t size;
>   	/* Reference to list of data blocks's sizes */
> -	u32 *blk_sizes;
> +	__le32 *blk_sizes;
>   	/* Offset into the fragment block */
>   	u32 offset;
>   	/* Offset in which the data blocks begin */
> diff --git a/fs/squashfs/sqfs_inode.c b/fs/squashfs/sqfs_inode.c
> index 20085f8912b..4cb9205efb5 100644
> --- a/fs/squashfs/sqfs_inode.c
> +++ b/fs/squashfs/sqfs_inode.c
> @@ -227,7 +227,7 @@ int sqfs_read_metablock(unsigned char *file_mapping, int offset,
>   		return -EFAULT;
>   	data = file_mapping + offset;
>   
> -	header = get_unaligned((u16 *)data);
> +	header = get_unaligned_le16(data);
>   	if (!header)
>   		return -EINVAL;
>   
