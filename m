Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041DB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 01:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w7si7Pf1;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=eePqkgfQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4BDE81E73;
	Thu, 17 Dec 2026 01:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MMmh3sm5GJ17; Thu, 17 Dec 2026 01:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D9CFE812C3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797472660;
	b=dJXd/U0umax0svnGiD0NTaMn75VUbLFJypHHWLNpil3TPFkwB5Nbtzp08tIZ42WPLvDr
	 KO9KSBVZguEtXZVo3221Rcp93yheqHg62hs6r5du7B5Od5JQ18z7yCIZKAvhjcXTPRW/l
	 F35BDLZ7GjAL5h7DpIOPHAgqioeVD0B4lwBQkMkFC/I3BabKe+YC9l3qIKWNsbGD4OwVM
	 Kj41s18Zl5YSx49OG7whnbPz2jzKoH04fXrjIBzRixxTsTX24NWf9m8HZ0ZGk99mtizVh
	 f9buG0lGA7RuEHKwa+MbaoV+InUXDuh0CKGoiCR49xhobrcjfVPZkg5AaD+htp6zw5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797472660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RsjrZ7bOFsRWos6ly4NVxByKQkgyqPhODni49u87r7Y=;
	b=l4GxL7mBI25qt0BYnuF/LBirkYYRBOiaiwmB7c7LOJ8BOSji6PPHFyjFxoO9p11TLwlo
	 oSIvIysGVtRHtRu8N9rTx1eMGmcPfwtNm2GH1hyRUmr47GiXFzEP/e6VxkPbnhwn9aVbr
	 5SctgVvNafehmK90udHIxLK8oUw0NJxhSAf+CbMFrgVfUTPeoc9d+9/dI3AxI48BH2vh5
	 ZpZt0aTmc2He565Hco781POfAsARxf1HeSCVByStzl5Qiq6nO6yM2M+yxx2uBA5KrnKFi
	 ZQwFJ1kKy9XyeHr98k3fbvG8J81zTmcmokk3U86QpTb51LgsFZcJFAKUuSe6JdAz8HA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797472660;
	bh=RsjrZ7bOFsRWos6ly4NVxByKQkgyqPhODni49u87r7Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w7si7Pf1po0mXmKqyG8MMnsFQSHnbDIFbEFLhLNmwLsM4zGfKOAVYoE0w55qqiUDB
	 2/JuQ2hiFhaIiG5WfPlCNtoOXHsJ6tI4wb4W0gR0gsumtFQEFfVvv2ybtSGHa31sem
	 NRQEsFA1KSdPRh9XkrxZuIzOAyHfn81FXkPlWKraTncrBz7JE7XQYtXNvCfCS3r3As
	 Jj4E794gLh/NmZPqqUiz8Y2AA5Is+JOIiWob4f7AeVNywkPGb6c4tCnZtwVLqqrTIK
	 TnrGDpDOOq+51Pr1kJYSnWifvn8qcnQ5dKXdvzDmEdCkRBsg4ttxH4dHHXR5i1b3dO
	 IWkKD1xFs/HiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9CFE812C3;
	Thu, 17 Dec 2026 01:57:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7F5C25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:57:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BA30760B42
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xZHb5o-VZCmW for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 01:57:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 49C4A60B3B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=eePqkgfQ
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 49C4A60B3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:57:35 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jqYnm5v1ZzKw4Q;
 Thu, 17 Dec 2026 02:57:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797472652;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RsjrZ7bOFsRWos6ly4NVxByKQkgyqPhODni49u87r7Y=;
 b=eePqkgfQCkRiuz4DJpvFNU6atzNrdNCLvXZznaRBfRylotHhUFNHG8vEyrWcDXZgwCYTin
 B0wiD6Skd12Hfrhkhss202XeDz9FFp6K9HUzdS/zdAT7q+Pnq11YyQzAPVlEstTDJEsJZc
 l77Z/zRJh28wS8akc+lgbCe6d/JNFhhi0dixYd8orbs29QRthKXi/9ckn09TkacnmrX2TV
 X6a25f/H9V9HrWY51+OJP8EfSJh3WMinSq1AN7znz5om/E05e94RkOmseiNIwZHZKXXD0y
 Af4gWeWN6hsgVrd0d0gpPsFrRShVBC6gDDcybw4HFgKz5rGP2NMBg1nMUcZsGg==
Message-ID: <a56609fc-09e0-4132-b1f3-f06e1089b49d@mailbox.org>
Date: Wed, 16 Dec 2026 20:36:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/11] env: flash: Add env erase and enable it on R-Car
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Johan Jonker
 <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Bradley Morgan <bradley.morgan@linux.dev>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
 <c22cdff2-2e8a-437f-8322-43f1b382e238@mailbox.org>
 <2c90c39f-ff53-4641-a7fe-a9cefd5a01d4@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <2c90c39f-ff53-4641-a7fe-a9cefd5a01d4@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 007c68be8fe8874e2d3
X-MBO-RS-META: 35kzbpuhhsahod5s6ua3h659okna3izt
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 2:46 PM, Clément Le Goffic wrote:
> On 12/16/26 1:39 PM, Marek Vasut wrote:
>> On 12/16/26 1:30 PM, Clément Le Goffic wrote:
>>> Add the missing erase operation to the flash environment driver and
>>> enable env erase on all R-Car boards.
>>> Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
>>> some saved environments.
>> Please split this into env changes, driver changes, config changes and send those separately. These patches go through separate trees. Thank you.
> 
> I'm not sure to fully understand, which commit is/are not atomic enough?
> Can't 1-8 be taken by Tom's tree and 9-11 by Renesas' tree ?
Yes, 01..08 is one series, 09 is a separate patch, 10-11 are another 
series, and should be sent as three separate series. They shouldn't all 
be combined into one single series of assorted patches.
