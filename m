Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 07:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h8aWkStD;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2yuCK6ID
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F12440682;
	Tue,  8 Dec 2026 07:58:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9GV0BZEDWkzZ; Tue,  8 Dec 2026 07:58:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 392FD406BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796716729;
	b=A2AFZ6ZIII1CLfuTrXjKRrZCglCxToN1pc1LsE/7jldDWmP63iaf+32reZ+2duQwl/DW
	 vAVfBKDGQ/ozwbu4jM60kEX/Kiq6NC/N8YADFmOdHL7W/5jS5O7ABXhIAX4XGHCLrrU4x
	 OYw9wkzL9VTISC8LRR9shZy/PKBcyzpB2FZueot+eHZ5g1zQSkt++cH8V8VgfC6HcGTX8
	 hUzFBJEEBozEw1Tmzzy49Ae6aQ6yVUaTKVIvLKbumyCbNgtUI9sii4yWhebtCPxlulHks
	 bbwKNQmXY41ATthCdaHkXTaJT5MM1zOdTKrBjDLfL+HJR78TpNR5rxXnhC/ByX23Bog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796716729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ReFvdBXB+ETN9IxMSDm8mGEskBSF5b5DoRpb2vt8d20=;
	b=XkBPub+enwS4z06AEcFnmcyJ1LWAKJgrVgohkfR42nrHaDBf3fyJHrC4M2Tn4ZtxlWwK
	 3FeFJq7rr5wUytecRIsiWUFMf0UrB6wufIFerIYTG1Qr7IuAjui1gyZrbzyWxyXopfAck
	 zhZE2CPbrQ3Zk3fZlRxhOFzLRxCvE6L8ophLC3/grt6eJgZ6+bcGzh2coUKRc0ILGj2u6
	 AplSstqz0j0URyWu8bdguz9/+Na+xLvoGvdoBV4Xe8JmKowOZo+2LvBX5cL/jm4ozJEhT
	 uY8w6nsXj6O5Zbt+5XSby9KE8aWP2fIBvuiy/B3hmG+4hG9AULpc2GVYUjxNOeTDhgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796716729;
	bh=ReFvdBXB+ETN9IxMSDm8mGEskBSF5b5DoRpb2vt8d20=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h8aWkStDLo6VI1EDYzgww6f/Wg9uWooTOKq4ZJRnyH971X1H7Da+9lAyF1xdYZ07A
	 7WJJCCwMi2KjV2ToO+/dD2CKr+zNMCSlefyg0TSgYXtiwejmV84qmLscyiI9qp6WeN
	 ycrfWbsZQs7IgW10vQGW7lz4Dg6IPmhgjzz2znm2WKxl1ANA+QSLkKpsjDpT6c8rML
	 K3xHAsq2vQEF7e6X9ymO8BIgJZSFv6OhbDlNuMT63cNsH41bnbETOYxrWGDDAg23D6
	 3cAyTxG0UUDVqXY+vCFQ5ABJqp+h8taBtXdRxFuYYmvJJcxO4SNxHV/3IqSnJ+wTBL
	 34r4loNXbx2Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 392FD406BD;
	Tue,  8 Dec 2026 07:58:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F045109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:58:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7C1B580879
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uPW7WvmE1-da for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 07:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 617368086C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=2yuCK6ID
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 617368086C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:58:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 204CA1A19BC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 07:58:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E423F60259;
 Tue,  8 Dec 2026 07:58:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DB33C11EA0806; Tue, 08 Dec 2026 08:58:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796716721; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=ReFvdBXB+ETN9IxMSDm8mGEskBSF5b5DoRpb2vt8d20=;
 b=2yuCK6IDpOiLFLFzJHHDRooKEQW4zi7RMO88lcPCx1h3qMg0oOauXAINWsOWNRP6PghrkG
 oDhkdvLplwIRlLh6W2JqBb5aJWF66JloaVhOV33DmJreGH86BVIHC7c+e14IhfhyYZIPvj
 EGoSTEu76/7/QS1LnTesonpg0qvTXC+gyMPVnz96T0bHfz5fd/jyWLUFiVFRCLl7vhtlYh
 3M6skVCa/Vq5zwvobsBGgjqckbjEF8mYnwo4Em6Zzh0JhlSviQqiHxva8RiZEDPiInZldH
 KxGjMrJ8VRZvyPst650HO1ivDeqOnIqaa0+HsT/3O4ribr6Krs3vGnohDA9QAQ==
Message-ID: <15215bc8-a449-4dd4-a326-6357fc9adbc1@bootlin.com>
Date: Tue, 8 Dec 2026 08:58:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] fs/squashfs: fix out-of-bounds free() in symlink path
 resolution
To: Dilip Mallavarapu <dilipchowdary21@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: joaomarcos.costa@bootlin.com, thomas.petazzoni@bootlin.com,
 miquel.raynal@bootlin.com, trini@konsulko.com
References: <20261207053332.198469-1-dilipchowdary21@gmail.com>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <20261207053332.198469-1-dilipchowdary21@gmail.com>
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 07/12/2026 à 06:33, Dilip Mallavarapu a écrit :
> sqfs_clean_base_path() calculates the starting index for freeing
> base path tokens. When this index becomes negative, the cleanup
> loop can access memory outside the allocated token array.
> 
> Handle negative starting indices before entering the cleanup loop.
> Normalize a starting index of -1 to zero and reject indices below
> -1, releasing the allocated base tokens before returning an error.
> 
> This ensures that the cleanup loop operates only on valid token
> indices.
> 
> Signed-off-by: Dilip Mallavarapu <dilipchowdary21@gmail.com>
> ---
> Changes in v3:
> - Preserve valid root-level symlink resolution as suggested by Richard Genoud.
> - Reject excessive parent traversal.
> - Restrict memory cleanup to valid base path entries.
> 
> Testing:
> - Normal sandbox build: successful.
> - SquashFS regression tests: 3/3 passed.
> - ASAN-enabled sandbox build: successful.
> - SquashFS regression tests under ASAN: 3/3 passed.
> - No AddressSanitizer errors observed in the test logs.
> - Checkpatch: 0 errors, 0 warnings.
>   fs/squashfs/sqfs.c | 15 ++++++++++++---
>   1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
> index 2092e3c1c71..56f97c1a020 100644
> --- a/fs/squashfs/sqfs.c
> +++ b/fs/squashfs/sqfs.c
> @@ -391,12 +391,21 @@ free_strc:
>    */
>   static int sqfs_clean_base_path(char **base, int count, int updir)
>   {
> -	int i;
> +	int i, start = count - updir - 1;
>   
> -	for (i = count - updir - 1; i < count; i++)
> +	if (start < -1) {
> +		for (i = 0; i < count; i++)
> +			free(base[i]);
> +		return -1;
> +	}
> +
> +	if (start < 0)
> +		start = 0;
Just a niptick, but I find:
if (start == -1)
is more readable here.
But it's not a blocker:

Reviewed-by: Richard Genoud <richard.genoud@bootlin.com>

> +
> +	for (i = start; i < count; i++)
>   		free(base[i]);
>   
> -	return count - updir - 1;
> +	return start;
>   }
>   
>   /*

Thanks!
