Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3B9606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uUyb83Lh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jsomnoal
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D269E81F46;
	Thu, 10 Dec 2026 13:48:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V6KlerKj8SxF; Thu, 10 Dec 2026 13:48:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9F0781F0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910535;
	b=JM2YZEyHBYo4wOEy/mC1dWAPFmg4qdpm8EPGWsWAx4R5ejaS3iBjZJ7bqVsHr4eQd3zx
	 oQ815YTu/zkc6BBaRUqzVr0kYUh3E8QByi8kYwJ14pEI7XwoAbiAVp86X4sERlX5dB5yp
	 Co7dwtRRi3KmxlkIVvYJ6VS+BVgfRSXySBQ88rroEA7/tqR0ZC5RHQWqxvNT2XdEztumv
	 hHQqLRLLfs8+KGiHUVWLESOHqDww/DV8sRXq7WvYt90ELfJe5jmcURn3/c7oMOW3/AAJS
	 fvAYI5+1mLpEy3lrYM/Rz9EtD+24xwpPOLiEJzgaXvRfXCqFCjFT/nBBkOxnbvljz9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vSLjZtF7Ixkvoq0WyYYy44I6mBS6Dpq8k43isC6naEY=;
	b=aNNbzdUwzd0XVJsoxgTD0giPbAWSolL9vPxgpKbsTU8Vpjli0gpE7Ax5INukEMtwj1qM
	 8q3SsXSc0g5729PyksE0Q7ZzHZSJrCCtB88UkzMNjXX3T2LezpBErSazxjvzCHaEku1Eq
	 EgFs6atw7jPJ2D4IZxBDC+50BY2TToQJ1aU2Be2AgAfq+6x3Zd1XGDa6m6pESa08okIIc
	 gA98ROBOJ0cHwYuy4fELAZXHeXN4iW1nTdkAnug6JKGyVHMCPkTOBFHya8gi5i5wr7HRF
	 IPiB3bdP0kcgDJkecVphc0OEGCzwL12b++jMhLRVzwdUvhfdq/s4kioqdSIWHfnw2Zg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910535;
	bh=vSLjZtF7Ixkvoq0WyYYy44I6mBS6Dpq8k43isC6naEY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uUyb83Lh2aQ8jkhjmeVAf6N2RLVsWIpZv3uU01pxASClCzwizdbSTneguvs4r3o0m
	 aqMBgg/1NgBhf3hkM6GulTJuarrENp2kfSHYPah6+N+JmILT45/61U+AVHn2F7soP1
	 S3/57giN1LBRXbjAeDj5ACOKbAdOZ8Ur5Tng8XDwBEua3o60VRcn/fUt2l7k2qacHg
	 USWDl/qX5C+3wuo/rajlFYJwwmenkeeLDCmDTN5UkeAINsMncwZW3dRNT/7Hfd7wh4
	 m0crH8K98TEYUyYmHEjkt49A4zZYCKmWTmqBOCDxuzj5XiaMObmrzgAo57qx05bCMf
	 6XLL/68P69Xuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9F0781F0B;
	Thu, 10 Dec 2026 13:48:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E8F2372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:48:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A3DA940B2E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ORLl1jPwAbvd for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 205D740AEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Jsomnoal
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 205D740AEB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:48:50 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 9750A847DF; Thu, 10 Dec 2026 14:48:47 +0100 (CET)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 26E3B83108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 14:48:40 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=mkorpershoek@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 816CB453C5;
 Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBC31F00936;
 Thu, 10 Dec 2026 13:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796910518;
 bh=vSLjZtF7Ixkvoq0WyYYy44I6mBS6Dpq8k43isC6naEY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=JsomnoalBbuHWVNMwpUhfJnQXkrgUiY0JzdGAdo8sbFYnGamIvZOCFbJB8HGgbmhw
 jsP8VUpy8mG83z3bhk8gE/g9XCHQA4fqpC7HGyxD0rHyo5xngYoSyD/zKlj6Pgjzn7
 kQYdJ/jY9RP4q1mieECVTld92DxISuhzRwIdv5aCN2A4SIy2bbRy/ZSCxKui6z1TC6
 LsYAZ0eH8jsT/kCdyJOYsePh/WjwiCz0RdzWR7AWQO9zFekQYnvRDcMfSh1LFF08As
 HKZV8vX3tuhS8FvPvaZiaZ2wmyMuocFNMG6/0jHTrfIWpYaksNcK+cSVtj/WQL7O6v
 Kg3LQGbcTMeUQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] lib: sparse: Reject sparse images that are shorter
 than they claim
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.denx.de, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Yao Zi <me@ziyao.cc>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Heiko Schocher <hs@nabladev.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>, 
 Francois Berder <fberder@outlook.fr>
In-Reply-To: <20261124-sparse-bounds-check-v1-1-2382566b6a0b@oss.qualcomm.com>
References: <20261124-sparse-bounds-check-v1-1-2382566b6a0b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:48:34 +0100
Message-Id: <179691051436.91736.16541842613479153811.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4722;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=PNfge6+L6F5vWxmji5T2SAWjsIQsmALBxNFN2bcKi3E=;
 b=kA0DAAoBGQ0dtGZOGTUByyZiAGsarbTInGjw2llwNrC0fUGz8klmAufjWjXJNxR5xBK8cUhji
 okBMwQAAQoAHRYhBC7pQqe2H2q+UxOtABkNHbRmThk1BQJrGq20AAoJEBkNHbRmThk16ZAH/j/h
 NnoFsRxNQP3rIHDhEbx27L/Bz4ANwOT76LtgsFZ0IfgEaAjQNPvlIusFHE5hW9r1QSH1+SUctBb
 uFhTFQ8tPyI+Tsq24ws899krlTKatalX6zjgar9Wo6cHBgiXEOvC/y+MhLtYOeaE0KGl/nUHFbl
 6IOEwKkCjmvRFv77n7k5UM6OWWLv0NqSKVhjzgtXL2gdaBZrxm8qshrDwSa0lH9tWmVU2a72jkB
 h0JTdkpSQJCHhgXZOFf2K9JLCL3uUUHQ2FPhC8Bgkgx8I7+/3nHFHApn/D8gNEHeku6SjmdbYO/
 RVWkstxlAjMLkbanT/xBg06xuKcsey/GZnZiSeo=
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

Thank you for the patch.

> write_sparse_image() walks the sparse header's total_chunks without
> knowing how many bytes were actually downloaded. If the image data ends
> early, it keeps reading chunk headers from whatever is left in the
> download buffer and treats that stale data as a chunk, so the user only
> sees a misleading "Unknown chunk type: 0x14" error. A stale RAW or FILL
> header could also make it read and write data from past the end of the
> download.
> 
> This happens in practice: when host fastboot splits a raw image whose
> size is not a multiple of the 4096 byte sparse block size, libsparse
> cannot write the trailing "don't care" chunk. It reports
> "write_sparse_skip_chunk: don't care size ... is not a multiple of the
> block size" but still sends the sparse header with the original
> total_chunks, so the stream is one chunk short.
> 
> Pass the size of the downloaded data to write_sparse_image() and check
> the sparse header, each chunk header and the data of RAW and FILL chunks
> against it. A short image now fails with "sparse image truncated"
> instead of reading past the end of the data.

The commit message is quite verbose, but does not mention why we could
not calculate the size in '=> mmc swrite'.

Please rephrase it to be shorter and include a justification for mmc
swrite.

> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>  cmd/mmc.c                       |  2 +-
>  drivers/fastboot/fb_block.c     |  8 +++---
>  drivers/fastboot/fb_mmc.c       |  3 ++-
>  drivers/fastboot/fb_nand.c      |  2 +-
>  drivers/fastboot/fb_spi_flash.c |  2 +-
>  include/fb_block.h              |  4 ++-
>  include/image-sparse.h          | 13 +++++++++-
>  lib/image-sparse.c              | 57 ++++++++++++++++++++++++++++++++++++++---
>  8 files changed, 78 insertions(+), 13 deletions(-)
>
> diff --git a/cmd/mmc.c b/cmd/mmc.c
> index 81b1ca4ad846..8afccded47f5 100644
> --- a/cmd/mmc.c
> +++ b/cmd/mmc.c
> @@ -434,7 +434,7 @@ static int do_mmc_sparse_write(struct cmd_tbl *cmdtp, int flag,
>  	sparse.mssg = NULL;
>  	sprintf(dest, "0x" LBAF, sparse.start * sparse.blksz);
>  
> -	if (write_sparse_image(&sparse, dest, addr, NULL))
> +	if (write_sparse_image(&sparse, dest, addr, 0, NULL))
>  		return CMD_RET_FAILURE;
>  	else

[...]

> -int write_sparse_image(struct sparse_storage *info,
> -		       const char *part_name, void *data, char *response)
> +/**
> + * sparse_overrun() - check whether a read would go past the downloaded data
> + *
> + * @data: current read position
> + * @end: end of the downloaded data, or NULL if the size is unknown
> + * @need: number of bytes about to be read from @data
> + * Return: true if reading @need bytes at @data runs past @end
> + */
> +static bool sparse_overrun(const void *data, const void *end, u64 need)
> +{
> +	return end && (data > end || need > (u64)(end - data));

Why do we have to do pointer arithmetic here? Can't we track the byte
counts instead?

I'd like to avoid doing pointer arithmetic here since that can cause
undefined behaviour if data and end do not point to the same object.

This can happen, since we call data += sizeof(chunk_header_t);
It's totally possible that in that case, data no longer points to the
downloaded data.

See https://lwn.net/Articles/278137/

> +}
> +
> +int write_sparse_image(struct sparse_storage *info, const char *part_name,
> +		       void *data, size_t data_sz, char *response)
>  {
> +	const void *end = data_sz ? data + data_sz : NULL;

As mentioned previously, let's use the amount of bytes that have been
written instead of doing pointer arithmetics

>  	lbaint_t blk;
>  	lbaint_t blkcnt;
>  	lbaint_t blks;
> @@ -127,6 +141,15 @@ int write_sparse_image(struct sparse_storage *info,
>  
>  	fill_buf_num_blks = CONFIG_IMAGE_SPARSE_FILLBUF_SIZE / info->blksz;
>  
> +	if (!info->mssg)
> +		info->mssg = default_log;
> +
> +	if (data_sz && data_sz < sizeof(sparse_header_t)) {
> +		printf("%s: Sparse image truncated\n", __func__);
> +		info->mssg("sparse image truncated", response);
> +		return -1;
> +	}
> +

With this check this early, we no longer print the debug() section that
shows all the entries of sparse_header.

Why can't we call it after the debug section?

Thanks,
Mattijs

>  	/* Read and skip over sparse image header */
>  	sparse_header = (sparse_header_t *)data;
>  
> @@ -139,8 +162,11 @@ int write_sparse_image(struct sparse_storage *info,
>  		data += (sparse_header->file_hdr_sz - sizeof(sparse_header_t));
>  	}
>  

[...]

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>
