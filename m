Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42802606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k51Ck2a8;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ckO2QeRX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 157DF60712;
	Thu, 31 Dec 2026 03:55:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JsOruYs0GAxH; Thu, 31 Dec 2026 03:55:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6F34E60727
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689305;
	b=HML2oq6XJ5BEYAxF/BVQmgxmXE+i1fxPLS1XfIfCZ8wbnYw7ZjZohEmagl4d5R9IkI5E
	 /0EdIvOKJ+DBPbkW+BA/FImJjtTYD93Ia/j/3qkffT1Zj9ODDG7AUq7TtPlkmtLWXsfCj
	 Cm2z9dX/4LVrGR/wZLcIFMyiwl22+u3QSoXCqsBoDWzZQOjY35WSS3kZK8gsLB7Mf+lbm
	 S6sbYbnWGQQatd6/77Mdqk3/QwB3WB6DKrogz6FC67pgSQbKW1TfgTp8pom3tbrHFUZMp
	 PkSg72CHg+fVwBzCPM9Uh5V43/OD6Xolmj7E2zDERERiMDHgVLwVhXbPsC/8dCP3/Sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ew/wVuZ/9yCLM832k1Oh/aaf3WH8Ff4YoLAD0XlsamU=;
	b=k0wJg6biA7maXIReRgpDDFgbF+GAkdQ/8u2U5VY8xmFVAbgnZIBUt7KSqexdaUKzd4G3
	 ulg/604O4MjeZrmh6l28j8+4IM+ZCU1r5ZyLoP0o8KDkrN7veC2bD38xBSe8ZOG1lqMgb
	 tQYI0sQAhdeyA0Obp/Dv47cGop3RPcdnQ3O9SuWKsL1g/UbRWuLr1fm3FXedieav2W09v
	 anJpCXUikHPjf03EnRtNSGtPztiqXkS2a4HPk8LVjGpLcn6pjmAzQfyyoMJPsMueIe2Yy
	 QN96uGOMyeeuQGvoN5EQdyctDExGrZF+wJQDiN3v2AeNVKAnhdsIho+EzpRiPp8qlPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ckO2QeRX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689305;
	bh=ew/wVuZ/9yCLM832k1Oh/aaf3WH8Ff4YoLAD0XlsamU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k51Ck2a8WOsdVKRR5u+J0q6zhJShwKrsxZrsw5kbdI4yekRKHdaiLwf/tQv27b6Yt
	 +R20IOPXAnEIfIxEV7xhRL5Js27N/l30xkjW9xIP4xmIzh++ukiQaOWnZEd7Xv9gNr
	 G0Qx177MIo1f1CxgZkgVLjx8AfsVTW4yCoLVL/twFNulrcust3PopZkSwA9bSTt2Yg
	 GsYGVSGp/g9/E1Z4u81Oa3Ndiw9/jRpzlpAoSwhqtQ0+LNxfr9sIvL2aYwRFi773RO
	 X6WJdXxbPfVf/h9Iyvcq6157XhP2giKfnT5Q1GG12th/QhKWNuCIo5Kh8FV8xZDX37
	 iNLZrjXBkkgwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F34E60727;
	Thu, 31 Dec 2026 03:55:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 742E2D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 645D660707
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LMU8WdyeLtMb for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8F0CD60710
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=ckO2QeRX
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8F0CD60710
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:43 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k0CkT0KcXzKnV8;
 Thu, 31 Dec 2026 04:54:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689281;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ew/wVuZ/9yCLM832k1Oh/aaf3WH8Ff4YoLAD0XlsamU=;
 b=ckO2QeRXIxgkHuUC7UK1/gTDxHMcl3V46DNFVy3ZJdSg0lhqBDLxtbbO4Y7g7AM0xA15Ig
 HHll5O9NwS5Lt3nLLTPwsLhffGKbfRhRhBLF4Hp9kkOw7k4QkxFLua/Ru4SYAleIUnnxBX
 MDtqVyEFZB6+Ek46Lx3dBRmGYTKuIvvswlzPKRatRAz5ntSMTxYtcChEWpeWNvtqVvPDxa
 m3N2ZvMh6cuzYVmYFvBun/YKT8CDLnbxb07FwXHLr72sbzlfE2z5iRI5bZZqClC+A0Kvup
 wfhHE9YTJL9d9lN6eg+SlzmKM+NR3vT3EW6MZsoAVqYwchLteee4Jt6en962aw==
Message-ID: <3b29a179-3950-471f-b8ec-5856d94e7489@mailbox.org>
Date: Tue, 29 Dec 2026 23:59:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 12/14] env: flash: Only mark a valid copy active in
 env_flash_load()
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-12-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-12-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 5114f5a9865ce9ad8c2
X-MBO-RS-META: gazqpmcetm5xyn51jriw9g94q48erwrj
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> When both copies are blank, env_flash_load() still writes the active flag
> into the current one and warns that it recovered the environment.
> Check its CRC first, as it is done for the obsolete flag.
> 
> Boot with two blank copies, before this patch:
> 
>    Loading Environment from Flash.... done
>    Un-Protected 1 sectors
>    . done
>    Protected 1 sectors
>    *** Warning - some problems detected reading environment; recovered successfully
> 
>    *** Warning - bad CRC, using default environment
> 
> After:
> 
>    Loading Environment from Flash...*** Warning - bad CRC, using default environment
Does this happen even with current stock u-boot/main ? If so, this would 
be a bugfix and should be handled separately from this series.

I would still expect env_flash_init() to set gd->env_valid = 
ENV_INVALID; , since env_flash_init() already does crc32 of both env 
copies. Is this not happening ?
