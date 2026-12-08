Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B6C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 08:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pbF9tG93;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EmKJs2iv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 103BB405D0;
	Tue,  8 Dec 2026 08:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E4t0Q7-ISrfw; Tue,  8 Dec 2026 08:57:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2602E40598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720269;
	b=VuWUWvGtmsMihar5sLD4A2De44ggJa1SOH9u7afqpiZZiTyvT76DdOeJSKJyCLAWQYW/
	 N2LGd1fA7pEIYJ9ay8gHkVF5ZYJeQBoL71KhUC0TQaGrFSGekaQk5tafx1hMgPRzNoptb
	 hye/+PnGdKl9P01lPpBuHk1bdmH2hhFtvhQF2fsKcBFc+YkjaGjjei3HwT6F18ntB+1qJ
	 +AydVkFYUXEFaxrRY3qdoKtCaZC3gZ3uWL92EJa7+OQcG4whwk7s422dgE0oMSDEO94IQ
	 0BJp2Au9UsyTw4/cjvpsxm/5iUthpecE62bi/jqcX7+/iLt0T18rga9D+CSIYNUSPwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4ij5xIrfQ0BPVced1THqNKDZWz+5q5G/l6OnXaiX2xM=;
	b=ozJ+gftqeXU3bcH7M812pT6LlucNwAaA2z2H2zzQxYTXYAqz8QLtkWCLMX3DpIeE/+H7
	 7k/JCHdTg0ziBgWzwp/k3eh8Gb70uc8CJxPZZrF3PQv+TmJxDpJcgDKKMCpOV3QS4uGWW
	 36PorN68YvmKkK2F5hIEOOIhglC/mN6JbD1O6pyTdhqd8UXYuVzGor3voXtayIsq/1PmJ
	 wiJSWopjmMbxz1h0B4PoNBv2Xce52NkRThzZpdNpb9u5aNkrDM9OpwQAfWn8WCtgkJjvi
	 9HfdE/urAsl/c30D2TJm55keVlc8LHlKyxFKNqnUdrAsXy188VPqZH4rkfTN2vFMI/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720269;
	bh=4ij5xIrfQ0BPVced1THqNKDZWz+5q5G/l6OnXaiX2xM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pbF9tG93OGPLoy1QtL3M8g/RmCpiWz05CJslvViebTwU3xMabI9/8lIeu9S57+y4h
	 orPVtwbJqBv0HRC9uUnNjA87eYxa1aaDXaLUCWDl8oDt2L+WwQe/uqpqHUYesKHWdj
	 xlBWPYiENQzIC9lLFsBsYM9DT17KN7wjUYAOZOOqlsSDBf/2+rWPKSPlhNbal0MEmo
	 p/jIU3RudI3M1CoJSuhfP4ZS/Q+TK8g8aYSPoj7T9t5oHCV/NOtwaTDi1nw9zxAfBL
	 xWgdI1tQ43E4jSF1DOA6oCwcF6Qy3/zJAE2WDMxvWI5ibmaoqtl31w6PFQEAwMT69O
	 4pd9pAtrfxBoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2602E40598;
	Tue,  8 Dec 2026 08:57:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 39E2C95F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:57:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F6DD80DAF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tyWiFPrH0XN9 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 08:57:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2638280DAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=EmKJs2iv
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2638280DAE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:57:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 60B4D1A1939;
 Tue,  8 Dec 2026 08:57:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2E90760259;
 Tue,  8 Dec 2026 08:57:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EA2FD11EA0806; Tue, 08 Dec 2026 09:57:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796720263; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=4ij5xIrfQ0BPVced1THqNKDZWz+5q5G/l6OnXaiX2xM=;
 b=EmKJs2ivUaURg3pAT07dfFnQzyq/rSyBHIdz9slEuSCQp8wz0TyXQGoeyteYHXcxLW7r3g
 Ohl5N6HddGrKQEezTlBUMPg5cYN1K0SaWJ/+ngwVQTnJ1ZhR8kxwAuSOO0hp69CFPWM6bt
 M5fjLvkGU5uKBVuA8iN9MfprvMVRMsRxPLuGV5WlKleXzNeNlmy4ob5PeG3bV2oOpPOHxI
 kDWTUIulmhbhfXwTMbqnTrCn08O1j8ksHwQGBDJQaMSRKhojsB+y+Y78J3/mBPdOyOD0Qu
 GLq2aBZSYZCR6oGKXz7F6cnZF4muBTExzTsl00SLXo+wWYpB+Q0yNaioyonBRg==
Message-ID: <344e0f16-db86-41a0-87a4-d7cc8a1ea769@bootlin.com>
Date: Tue, 8 Dec 2026 09:57:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] fs/squashfs: Avoid 64-bit divisions
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>
References: <20261125124259.95636-1-pepe.schlehofer@gmail.com>
 <20261125124259.95636-3-pepe.schlehofer@gmail.com>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@bootlin.com>
Organization: Bootlin
In-Reply-To: <20261125124259.95636-3-pepe.schlehofer@gmail.com>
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

Le 25/11/2026 à 13:42, Josef Schlehofer a écrit :
> On 32-bit PowerPC, GCC turns '/' on u64 values into calls to
> __udivdi3(), which U-Boot's private libgcc does not provide.
> 
> Use lldiv() and DIV_ROUND_UP_ULL(), as commit 92080c6ef6c7 ("fs/squashfs:
> use lldiv function for math") and commit aeea67f9a033 ("fs/squashfs: use
> lldiv function for math") already did for other divisions here. The
> divisors are block sizes and fit into 32 bits.
> 
> Suggested-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Cc: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
> Cc: Richard Genoud <richard.genoud@bootlin.com>
> Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> Cc: Miquel Raynal <miquel.raynal@bootlin.com>
> Cc: Tom Rini <trini@konsulko.com>
> ---
>   fs/squashfs/sqfs.c       | 21 +++++++++++----------
>   fs/squashfs/sqfs_inode.c |  5 +++--
>   2 files changed, 14 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
> index 0ea6dcaba1a..7b4f1310c00 100644
> --- a/fs/squashfs/sqfs.c
> +++ b/fs/squashfs/sqfs.c
> @@ -95,7 +95,7 @@ static int sqfs_calc_n_blks(__le64 start, __le64 end, u64 *offset)
>   	start_ = lldiv(le64_to_cpu(start), ctxt.cur_dev->blksz);
>   	*offset = le64_to_cpu(start) - (start_ * ctxt.cur_dev->blksz);
>   
> -	return DIV_ROUND_UP(table_size + *offset, ctxt.cur_dev->blksz);
> +	return DIV_ROUND_UP_ULL(table_size + *offset, ctxt.cur_dev->blksz);
>   }
>   
>   /*
> @@ -131,7 +131,7 @@ static int sqfs_frag_lookup(u32 inode_fragment_index,
>   	n_blks = sqfs_calc_n_blks(sblk->fragment_table_start,
>   				  cpu_to_le64(end), &table_offset);
>   
> -	start /= ctxt.cur_dev->blksz;
> +	start = lldiv(start, ctxt.cur_dev->blksz);
The only point I see there is that on a 64bits machine, it was a u64/u64 
division and now it's a u64/u32, because ctxt.cur_dev->blksz is unsigned 
long.
But lldiv() is already used with lldiv elsewhere and squashfs blksize 
can't be bigger than 32bits anyway.
So:

Reviewed-by: Richard Genoud <richard.genoud@bootlin.com>


>   
>   	/* Allocate a proper sized buffer to store the fragment index table */
>   	if (__builtin_mul_overflow(n_blks, ctxt.cur_dev->blksz, &table_size)) {
> @@ -170,7 +170,7 @@ static int sqfs_frag_lookup(u32 inode_fragment_index,
>   	start_block = get_unaligned_le64(table + table_offset + block *
>   					 sizeof(u64));
>   
> -	start = start_block / ctxt.cur_dev->blksz;
> +	start = lldiv(start_block, ctxt.cur_dev->blksz);
>   	n_blks = sqfs_calc_n_blks(cpu_to_le64(start_block),
>   				  sblk->fragment_table_start, &table_offset);
>   
> @@ -792,8 +792,8 @@ static int sqfs_read_inode_table(unsigned char **inode_table, size_t *out_size)
>   
>   	table_size = get_unaligned_le64(&sblk->directory_table_start) -
>   		get_unaligned_le64(&sblk->inode_table_start);
> -	start = get_unaligned_le64(&sblk->inode_table_start) /
> -		ctxt.cur_dev->blksz;
> +	start = lldiv(get_unaligned_le64(&sblk->inode_table_start),
> +		      ctxt.cur_dev->blksz);
>   	n_blks = sqfs_calc_n_blks(sblk->inode_table_start,
>   				  sblk->directory_table_start, &table_offset);
>   
> @@ -888,8 +888,8 @@ static int sqfs_read_directory_table(unsigned char **dir_table, u32 **pos_list)
>   	/* DIRECTORY TABLE */
>   	table_size = get_unaligned_le64(&sblk->fragment_table_start) -
>   		get_unaligned_le64(&sblk->directory_table_start);
> -	start = get_unaligned_le64(&sblk->directory_table_start) /
> -		ctxt.cur_dev->blksz;
> +	start = lldiv(get_unaligned_le64(&sblk->directory_table_start),
> +		      ctxt.cur_dev->blksz);
>   	n_blks = sqfs_calc_n_blks(sblk->directory_table_start,
>   				  sblk->fragment_table_start, &table_offset);
>   
> @@ -1603,8 +1603,8 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   		start = lldiv(data_offset, ctxt.cur_dev->blksz);
>   		table_size = SQFS_BLOCK_SIZE(finfo.blk_sizes[j]);
>   		table_offset = data_offset - (start * ctxt.cur_dev->blksz);
> -		n_blks = DIV_ROUND_UP(table_size + table_offset,
> -				      ctxt.cur_dev->blksz);
> +		n_blks = DIV_ROUND_UP_ULL(table_size + table_offset,
> +					  ctxt.cur_dev->blksz);
>   
>   		/* Don't load any data for sparse blocks */
>   		if (finfo.blk_sizes[j] == 0) {
> @@ -1677,7 +1677,8 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
>   	start = lldiv(frag_entry.start, ctxt.cur_dev->blksz);
>   	table_size = SQFS_BLOCK_SIZE(frag_entry.size);
>   	table_offset = frag_entry.start - (start * ctxt.cur_dev->blksz);
> -	n_blks = DIV_ROUND_UP(table_size + table_offset, ctxt.cur_dev->blksz);
> +	n_blks = DIV_ROUND_UP_ULL(table_size + table_offset,
> +				  ctxt.cur_dev->blksz);
>   
>   	if (__builtin_mul_overflow(n_blks, ctxt.cur_dev->blksz, &buf_size)) {
>   		ret = -EINVAL;
> diff --git a/fs/squashfs/sqfs_inode.c b/fs/squashfs/sqfs_inode.c
> index 20085f8912b..d43277f06e7 100644
> --- a/fs/squashfs/sqfs_inode.c
> +++ b/fs/squashfs/sqfs_inode.c
> @@ -7,6 +7,7 @@
>   
>   #include <asm/unaligned.h>
>   #include <compiler.h>
> +#include <div64.h>
>   #include <errno.h>
>   #include <stdint.h>
>   #include <stdio.h>
> @@ -122,9 +123,9 @@ int sqfs_inode_size(struct squashfs_base_inode *inode, u32 blk_size, size_t max)
>   			return -EINVAL;
>   
>   		if (fragment == 0xFFFFFFFF)
> -			blk_list_size = DIV_ROUND_UP(file_size, blk_size);
> +			blk_list_size = DIV_ROUND_UP_ULL(file_size, blk_size);
>   		else
> -			blk_list_size = file_size / blk_size;
> +			blk_list_size = lldiv(file_size, blk_size);
>   
>   		if (__builtin_mul_overflow(blk_list_size, (unsigned int)sizeof(u32),
>   					   &blk_list_size) ||
Thanks!
