Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1AC606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kVANBKHZ;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ccJaJJbZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6105740688;
	Thu, 31 Dec 2026 03:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g_-lshiS9BlL; Thu, 31 Dec 2026 03:55:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14B7C40689
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689303;
	b=HDeMvHWsTi5AulfcPWRt20ODuBpDJqT36truZlojv6hHLCRYAB5wCvrGMlZBNfgQFAfM
	 QxdRj59GBuHI7jZ6XcGfs9cwL98ZDppFQcN5t+wAtBse72nos2PIqf/Q7boaXjt5ezq+X
	 CIokljqP05CdxlTbBJaBU/lzor0zkb/nuMoIylBk5iRWg3uqHF94KZyZhWiQdCd8+lzOe
	 +czVcfafu9IN1Gj5yK+/AG1AgT39S7vDRvMEf7LiS0Q8SGdgU1eM/aIrMG3n17SAXPhFw
	 ID2X8sZrhSlrKT4Fn3+QyItlF8/umF42qQmaBfHBm6mz1h/O4R9xovYZg16G/X8HhCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689303;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=caOF+t0oqFRqV57XTmQL+4OGlLAAs44zMmq9IO/6Tnk=;
	b=Xg7Lxt8vuNMx3VOqsjc+ALs3k7a0RS7O4+xjSC7rWvtI12hPWHHGtVsh9Z4WkuAy0S+9
	 0D/m8eMDIiR5GwgS7CegnrXTW2EW6ZHuZgtDZsSeMNiw+RyG7DRnaeyV6dfoAvtRWNSgw
	 k+XC1sUT8vUIZC7j0A8luZ2DbUKUUXWi3dlJ5XeLppl62GLdbJImTLGeFHjynSxIynjEY
	 OOCWdBwuRVSptbkPmKt5LAQ9Pyu/SqyzJdKfubzIWj2HA6eCEypNxAyC0lQ2GMIlyFteH
	 OePZol5fEA3Y74LItcLI3nMOidCca8Ey4hahv2YYVIU0er2go53iAGTiBuhmTI25jUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ccJaJJbZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689303;
	bh=caOF+t0oqFRqV57XTmQL+4OGlLAAs44zMmq9IO/6Tnk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kVANBKHZSYgmkuO8k+P5+xxGqpp1rcfScQviphMuurGb8J6rJP1xV0DkS9nkOv/YF
	 tZCnaZjbbuhh2tWhUuKRS9qKcmHGoQBejF9bmb+ecWChq4EoSP7THeSmGCDoNLIIv+
	 9MREpXBEZgshIKjI0Ck4jsA5cFFvTcVpOEvSumePkzwCLE1nmYjk5aPu8iMRrxPsSm
	 0q6R8+VYpUFyMkMDMQrjYJvV+9F5EALY3Gln1UkTDbaoUEsMQ3JLYCjTSqpujFnfMy
	 c0sgV3P6z8InUXb+5FuhP2vEaBmbrpzG2IXSS3Nb57+kNeasL6l3mWYcLteJGi0/IJ
	 NIzZjJXC1C/dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14B7C40689;
	Thu, 31 Dec 2026 03:55:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 515B4D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 371CB4051A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hyBlFpnxQd44 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F3731405E6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=ccJaJJbZ
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F3731405E6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:43 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0CkS2sWHzKnBB;
 Thu, 31 Dec 2026 04:54:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689280;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=caOF+t0oqFRqV57XTmQL+4OGlLAAs44zMmq9IO/6Tnk=;
 b=ccJaJJbZLMWjXCDky3Uo/v1kONpKyj7Ir05wOijd6r+XVH5msrapgYfq6Grm/elNfLVjtu
 Qxme3TTTcP5shDwLc++cfbvIBFYSoSXMjVV9hWdp7nfWFfow6lPKgXp13cDjIBXYN50jwB
 FSe3qPo8NUb7Lo20seDE5lGQ0uNyVeGW1q9AB0QI3zoy4P1dOB6rfg92DpgUtyG7TWftsi
 Zm51tQQf62pGbjrHc7dJ2PQGVAOtPGAACYJ8R0W4VScXde4qlUlZD5ZWRTrgD9EiT+G0Ha
 muajK628Zsg3Eec1HIlFYMtkeOJsLZElafcUxUa2T+XsgIZCdvFE0GlpeRDG+w==
Message-ID: <65e688b1-cc37-4cf9-87f2-822ab42e6439@mailbox.org>
Date: Tue, 29 Dec 2026 23:52:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 10/14] env: flash: Use the same code in both
 env_flash_save() variants
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-10-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-10-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: b829760c9e23926218b
X-MBO-RS-META: qwytmu5k3swkz1r7iseoi9x8dhdhaxuh
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
>  From the copy of the rest of the sector to the final protect, both
> env_flash_save() variants do the same work on one sector. They only
> differ in their debug messages, in white space, in a comment, in the order
> of two declarations and in the name of the environment size.
> 
> Make that part identical, so that it can move to a common function.
> Also fix the coding style that checkpatch.pl reports there.
> No functional change besides the debug messages.
> 
> Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
> ---
>   env/flash.c | 47 +++++++++++++++++++++++++----------------------
>   1 file changed, 25 insertions(+), 22 deletions(-)
> 
> diff --git a/env/flash.c b/env/flash.c
> index 66adf47f9439..8d183ec4c197 100644
> --- a/env/flash.c
> +++ b/env/flash.c
> @@ -156,20 +156,20 @@ static int env_flash_save(void)
>   
>   #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
>   	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
> -	debug("Data to save 0x%lX\n", up_data);
> +	debug("Data to save 0x%lx\n", up_data);

It would be good if these cosmetic changes / alignment changes / churn 
were done before this larger rework, please see e.g. [RFC][PATCH 07/12] 
env: flash: Consistently use %x .

>   	if (up_data) {
>   		saved_data = malloc(up_data);
> -		if (saved_data == NULL) {
> +		if (!saved_data) {
[...]
