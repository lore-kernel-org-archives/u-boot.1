Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB3B606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 18:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HQh1AUbd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLeqZ3rP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F58F808BB;
	Mon, 30 Nov 2026 18:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EHb1K5tB_XZP; Mon, 30 Nov 2026 18:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42D4B809CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796065169;
	b=J/w5N6RQsjhn2ODHdo8669suYPDMGZtSV8WLAD8jYLF3Jxyt/so3yviHti5TgFWpwS/R
	 XVI708u/lv04oZ43ljdLwKYwtv0GW+HnwUOSnrVgCowprZDpCZ/Lfh9r9QnNvMOAnpsiF
	 mS1M507JGhUZ5/8941dmspVzIlm6aFNj8IdgePpZmcXphTDMZvyFDBOksmgQ8CjMnLMyz
	 6CfCEEmrnby9eUKrn91qvLQxn/cK8VvjKLQZ+5Gp167N7pMHs1ELBFlxad8tvvESBiFEo
	 S1xUBEGSVS0zhaDrCaf8GHJRBO7X6tHjlnwgjxenMDkWJKBErlW3LjnqrxCCAkDjecQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796065169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MhrSsmSBvY7K2iV4hEDD5koB/OvMLEScl/inoizXV6g=;
	b=Cv2mUHJ2ETc8rbLB3ceARZysfrc0C2xtuSVV2lgu6fwT5Q7sPay2Rl8Bz6GeYWBxU7bU
	 B37qQI0aOc+bJ5E486mz3959x81WXGgm3VYUYcPuMCBqiQinkNjAMry6mO80svrf4L4ze
	 FeA7hVljPu8nKvTVmIpybf5l/00/PhJc7QzNav6mJs6ueGtFrV7cyiUr5AOTcxnBsAuR3
	 jP5oH6cNHyB7CtEAkNs2/VdUjQn0mFKty6Cga+Jh211dyliw1Rq3YsBt3j2ayPwxTlme5
	 9e/lbKbmym7lcWUjJpBMb+4MRSna83T5csI+HbIHIiTVu2b/KaEESDF4Pc79n+gknzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796065169;
	bh=MhrSsmSBvY7K2iV4hEDD5koB/OvMLEScl/inoizXV6g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HQh1AUbdyTPpAqSlOtKytac4r5ewX8j5T63ytOVmggxDMSfkARnreGG1dm++KInvQ
	 xcGOd0Me2Fvt4sS24CbRoK71js/frLewLZnIQYxjNsEvy0BIY3b+Txb6n4idPXIj8M
	 Im/S3mg8XAOd0komL34BYkJ1rcFlPwDSp4Yh8VxxcIa3yCgChacDLWpPseNRt7gbny
	 M29B9TURDxo3f5fplmFCaQ06XGg7aWinb942PrxoZk2XamUdbIDvQpFSJubD0e0d85
	 0lCxjy+A0B/dVXFZqZR3MgZw6MYQTelinVIr6a8yi96TKpRDslE+inL7F7AhQtx59F
	 +W8+kTQjKQPkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42D4B809CA;
	Mon, 30 Nov 2026 18:59:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50239325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 360B04030B
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GGvnYAcaEAmk for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 18:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4B99F40246
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=chleroy@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WLeqZ3rP
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B99F40246
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E60F7423D9;
 Mon, 30 Nov 2026 18:59:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FFE1F00896;
 Mon, 30 Nov 2026 18:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796065165;
 bh=MhrSsmSBvY7K2iV4hEDD5koB/OvMLEScl/inoizXV6g=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=WLeqZ3rPKhXXAbGOCRtCt5g7ZyCx4VQ/4murEBdJEA7KUqqcQNu7YlDRVfPkdhUl8
 H4st269K/bDMavW3qCEACXJ5CfFvvjnpXxq9OT+WB8YOBWiHOYyqjdsF74OrL+3GV5
 srwy+J62XBc32wIDD2rTPcnpMOGjUis9dWg4HIJ6KGe8HKecvTiUX9GLDyDtl+aVpt
 WHcF7BxSke1N9wZV5x209psWQhXOwH3fFlmCZVqipiSbl5Dq13ieJsjSl4GXjvSrXa
 CldrVysEyq2UhC05O6AtO08GVoD8WAP8N6pcx+6JHb7FeCegb4yVbcQfXbgivxwXzj
 Ep3/15r2A68mQ==
Message-ID: <678964fd-978d-4e48-ac1b-cde5ad77e8d6@kernel.org>
Date: Mon, 30 Nov 2026 19:59:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] powerpc: mpc8xx: remove unused I2C DPRAM definitions
To: Jaeyeong Lee <lee@jaeyeong.cc>, u-boot@lists.u-boot-project.org
Cc: Bradley Morgan <bradley.morgan@linux.dev>, Tom Rini <trini@konsulko.com>
References: <179585333468.377168.5944554103549100837@jaeyeong.cc>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <179585333468.377168.5944554103549100837@jaeyeong.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 28/11/2026 à 09:08, Jaeyeong Lee a écrit :
> [Vous ne recevez pas souvent de courriers de lee@jaeyeong.cc. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> CPM_I2C_BASE lost its last user when the MPC8xx I2C driver was removed.
> 
> BD_IIC_START has had no users since the MBX boards were removed.
> 
> Remove both stale DPRAM definitions.
> 
> Suggested-by: Christophe Leroy <chleroy@kernel.org>
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

I think it would be more usefull if you tell exactly which commits 
removed stuff, in case you respin this patch.

Regardless,

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
>   arch/powerpc/include/asm/cpm_8xx.h | 3 ---
>   1 file changed, 3 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/cpm_8xx.h b/arch/powerpc/include/asm/cpm_8xx.h
> index 98476cdf..6a7fded0 100644
> --- a/arch/powerpc/include/asm/cpm_8xx.h
> +++ b/arch/powerpc/include/asm/cpm_8xx.h
> @@ -52,7 +52,6 @@
>    * DPRAM defines and allocation functions
>    */
>   #define CPM_SERIAL_BASE                0x0800
> -#define CPM_I2C_BASE           0x0820
>   #define CPM_SPI_BASE           0x0840
>   #define CPM_FEC_BASE           0x0860
>   #define CPM_SERIAL2_BASE       0x08E0
> @@ -60,8 +59,6 @@
>   #define CPM_POST_BASE          0x0980
>   #define CPM_WLKBD_BASE         0x0a00
> 
> -#define BD_IIC_START   ((uint) 0x0400) /* <- please use CPM_I2C_BASE !! */
> -
>   /* Export the base address of the communication processor registers
>    * and dual port ram.
>    */
> --
> 2.43.0
> 
> 

