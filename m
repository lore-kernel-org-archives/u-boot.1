Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841E2606A334
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MjT49fkh;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YCfA1OLx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCAF060B1A;
	Wed, 23 Dec 2026 23:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZfu_eLQ5iWw; Wed, 23 Dec 2026 23:42:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DE497608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069375;
	b=pgafKR6obPzDWpIIx42JG9IBNOuAWSAfW3uJiZjyLMGG3qqSeomrQ4EpFId0u0tcLXKO
	 yYLJlWidVBoRa9peKFOYQFBwRoy3UzeZqaBOuWaJBznogXS/b2rp02aEgu6inF6L8JwxR
	 F18zyWPZenJFjGGxNyiMAEDcnOk1zkwmWqBl/dxvoXxyG5sSZ79aev0dfUa2IvlmLVcO+
	 r+xfvZqSjIDPOXCpkeckDBKUirxK5e0Izo7FjyyiJhYkmb3boOmvgGtS19z7uSx/9/G80
	 O2GW9MPyQTWTGbJsC/93I2NXjU1qL+eIcPZfrDdeWef3t/ccxn4Me4Z9oK5oNCosRNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/s4Alylytr0/l8t1H7/k6znX+VK2CKWVLVODUNZHJVM=;
	b=oUEM9VMbcTRzh5QNIKuFTwXCPlNz5DkzMpJEuvoV9nSiC7XsnzGMdtk9Fa2/D0tRTXXi
	 CzmJMX6p1N1YqBLBK6zn3qVE8Kg5XwSlftG1NvCgYv+IMaAIRXULe88CM9REMXkcEYqTS
	 2nmWFUn6cQQxXwszvwMcozQMG/ZtzRKGdJ942gIdFedmywky1Vd4RB5RUii57ugM7+BTW
	 WDjnYOYFJE5MwA14htMs150TeNtMUAlSnLHTLP/5VdlxVS6FBa8pYzCONtiOyIrXgFqtU
	 5yHqGAb5APFqvX5dq7qZrzIiamDYvA9No1uWEcjc5t/UjnSFuxoCh52KwAyNnr7j3Mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069375;
	bh=/s4Alylytr0/l8t1H7/k6znX+VK2CKWVLVODUNZHJVM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MjT49fkhIsepgGUNjGW+noJsIDoUZg4JkX+uXnJAc/f1P45hG74iM1/zSi/1OM390
	 wADAmL8ux3Wu51ZvisRlEHe054nd5wY2GsViUgvwlsyE9E/gBz/UnYQYoQgVVJuKS4
	 ArUQrgvlJYspzVD/YEAJxoeW0mnAAOCw2d4JQQ0HLTwjlZ7pgek85j24RNxqKQ0tcg
	 bOp5RRRgczjOifmo2cqmQa5EWUkjASyIzDUP9kxlgj3JmtguTIUSc2SfPFn3SmGf4+
	 bs/metrOWjOeVLO4b2NlVzckuesWT5+Yj9T40RoKR3czkAqFNZ6gZz9UUs3a8oXCWi
	 V72fc+aoslkqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE497608F0;
	Wed, 23 Dec 2026 23:42:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A85722D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4E50240B69
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tzLzvx9Qn_ki for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 102D640B59
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=YCfA1OLx
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 102D640B59
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:42:48 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jvpT14311z8vcr;
 Thu, 24 Dec 2026 00:42:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798069365;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/s4Alylytr0/l8t1H7/k6znX+VK2CKWVLVODUNZHJVM=;
 b=YCfA1OLxuNUEsN4Qbh6j3p50HeCTcsdcUt3NkTRv8nWfuNs81FpQRLKneOMX7JcWo22yLU
 vVk402VqRbGL9UXtSVjZ1YgTGwS6NhQZNdnnz/KNlDhhxsl0RxuW4cfYWvJWyJgDWt0WZ+
 Imb/6AAtSFim+3ti2/qKsz9DmawNfUx50HQ1ZftuczEd6QZFUKxLu2bqUEcr2nUdneZAx5
 NdNUmXbmUqd5wX+6ukUDmrmfxaR6yH8Y0AQ6JQGWlA9eNx/vZYeLVIWa7Fm0GgMdzsmUMt
 YRYNI3EaOASBW1Rj71q5NoohbZqZbE1dRfcVCI0sWdGZTDIM2exaJnDK2VK9sA==
Message-ID: <d84f746b-c542-4303-a5e4-2fea53f4cbbf@mailbox.org>
Date: Wed, 23 Dec 2026 22:40:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] usb: onboard-hub: Add WCH-CH334(x)
To: Brian Sune <briansune@gmail.com>, u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org, trini@konsulko.com,
 fabrice.gasnier@foss.st.com, alchark@flipper.net, alan.tseng.cs@gmail.com,
 quentin.schulz@cherry.de
References: <20261220014245.3872-1-briansune@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261220014245.3872-1-briansune@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: dd466584206fa7b9742
X-MBO-RS-META: qwbd93734sne4nyhynbg117ypn6q8sbb
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 2:42 AM, Brian Sune wrote:
> Add onboard hub supplies, reset for CH334 variants with support and
> compatible string for this hub.
> 
> Supplies naming follow datasheet WCH CH334 [1].
> 
> Follows exist upstream YAML DT binding at:
> "dts/upstream/Bindings/usb/wch,ch334.yaml"
> 
> PID_L in datasheet only defines as "follow mode" and default is 0x91.
> 
> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> 
> For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
> onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
> 

The newline between tags is not necessary. With that fixed, applied to 
usb/next, thanks !

> Signed-off-by: Brian Sune <briansune@gmail.com>
[...]
