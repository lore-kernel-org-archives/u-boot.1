Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79490606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FFVGM/cs;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=TfoWWryv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2103040EC4;
	Wed, 16 Dec 2026 09:15:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJsoz4eZOMsv; Wed, 16 Dec 2026 09:15:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6496C40DED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412503;
	b=ix6xdwIlsuf8p8QBINNoBy8FaUaXuH+pExc5bYOekzIJhxEdlgWjsteoVHsrQxgRxKkv
	 wxkKA5g6ojWHmfH20VCWQumCYH+GKB3rHj1KzeBmdKqcWg6Zf8JHkwvlBEGHFgncNP14L
	 diK1zUf3OTORJ05+lxGib9AK4leejFM6C1phs2A5qAJosZRyRJaHL1pHdoVbmydXTnmj9
	 3clbx25tohKo/RmUFSt2keBiwnw5SA6azPhAfSblv+hKuTQw906db7HvebA7lNGBSNvCm
	 FnK+LFfgt0h6GcUzf1ebQKur54rKmiGnj6tcmL8HXdcdbalFzSmJce+9llDJ4qw1AXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zypDBFWqoqZfs7pLSCHmEB4A+jj7I4QlxL4I0o8iBw4=;
	b=cCTr0/D4BJRyfzi2dApAPRPWcx2rlqu1R624/wxR4EEqXoI8rm+WLQ9fEXbEsdkfuw9r
	 RNXjpEAnl0AGc4DsHiDR9FvzAWRri7BD1WPo4iysySoHqNziLWTUepjNuUA2QnmWt2JNi
	 B/J64cE5tHUrgiS6RMVeMNB+R4HJ6nK7pYPA4ra2hnb9VzU6y3/V0t2GStLnjOIPtmyUh
	 cSlZLdARWMWd0k2lZBXLDBp811ZVSM68I1VYCcgQPdfkZoRJKETLDGycBDYLwLKkQlNzp
	 59T0dey4YnM3b2aHSoTDbk5yv791KOy89xpcFOpgfxJQVBmNjJWInQCxBaqwm9v9wnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412503;
	bh=zypDBFWqoqZfs7pLSCHmEB4A+jj7I4QlxL4I0o8iBw4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FFVGM/csNbg/H4x/hshzkc8BKUGuUmxdg/tup7qy949bgaGNjVoSRf6Y90PVVSa2E
	 6ZGwKiC6n38L/xZrEHXbP1qsm+VV/9VkLClQM4VcTxdzpndq4tTtIh2s3jCDM0y25a
	 VwCk86WtViJ1W1T7Y++HFlfbtj8ekQB+l8fpz00v5/kiCf+C35Urw8VmVbMLzqjZ0O
	 q9wMMku/LSBejxhT/+Oz9wS/X8y4ntu7jYymoU3Mb3SBzrExjxzOA5iJNXgW6pmEFu
	 TpNoIvsrFdEqOFCxLtBcpm5JuMthq0uGpzv5eECf7nA06LL+tnnkMljMnJqmC+zaSO
	 1/XYFng/XAmbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6496C40DED;
	Wed, 16 Dec 2026 09:15:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A6DB3372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:15:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A467680F5D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h0SmNCecpujx for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:15:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DAE688129F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=TfoWWryv
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DAE688129F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:15:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6DD9C103972; Wed, 16 Dec 2026 10:14:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412495;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=zypDBFWqoqZfs7pLSCHmEB4A+jj7I4QlxL4I0o8iBw4=;
 b=TfoWWryv5iUdFehqwkfLK5faRkM8y9wYM2zdBEzko4wN42MEUCgQlEk6rHzF4TdRjlecwu
 maEmM1pQ+rMFRQsqzYwSAelr0Cf1TO5QK6adSCeOfCSG9XW3L4gQj9YQhSKpiaKhakwwu3
 +qhXMrKBm0S1R4ZFFHRCtLNko7UsK1bn/YXlr0/WmfxQml3+/r84/KQfTFsND7k+JYR+pj
 MzdykZJ0P5nNkiEZ9CQUV+MAcOob3hbJnGhMA3btW7nHRcuuMaBKu9JpuHMfrpVXvK/FPY
 XaZtoyx+AQB2YYYNilGZIPsCQbZwCnUm7YeL5Yev0JFeTausu2w3wBRXs+V96w==
Message-ID: <f9230030-c7d1-3020-230e-fc67b4ba9841@nabladev.com>
Date: Wed, 16 Dec 2026 10:14:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 04/13] powerpc: mpc85xx: Use the private libgcc with LTO
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-5-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-5-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:34, Josef Schlehofer wrote:
> The LTO link rules put $(PLATFORM_LIBS) inside --whole-archive. This
> works with U-Boot's private libgcc, but pulls every member of a
> toolchain libgcc into the link. With Debian's GCC 14.2, turris_1x_nor
> fails to link with CONFIG_LTO=y: ld rejects the hard-float members in
> this soft-float build, while other members reference __morestack_fail,
> __tls_get_addr or __SDATA_START__.
> 
> Select USE_PRIVATE_LIBGCC for mpc85xx LTO builds. An earlier patch
> adds the register save and restore routines it was missing. This has
> no effect until a later patch allows LTO on mpc85xx.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Bradley Morgan <brads@mainlining.org>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Marek Behún <kabel@kernel.org>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> ---
> Changes in v4:
> - no longer mention 64-bit divisions, which the callers in next avoid
>    now instead of the private libgcc providing them
> 
> Changes in v2:
> - new patch, instead of "Makefile: Link a toolchain libgcc outside
>    --whole-archive with LTO"
> 
> With the whole series, all 56 mpc85xx defconfigs link with
> CONFIG_LTO=y.
> ---
>   arch/powerpc/Kconfig | 1 +
>   1 file changed, 1 insertion(+)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
