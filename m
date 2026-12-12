Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B598606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ynXTShs0;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=NRqQvni/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC70640982;
	Sun, 13 Dec 2026 02:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kg2PBiqsy8Bq; Sun, 13 Dec 2026 02:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 430C54060C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128657;
	b=V7QUDXvy0ZCddmwhW7SOuYG8fIKWDkW8KKogXQfFd2ZuWBMFIsGaXu9gdlYSmWiN302p
	 qn27zr+F+nE6G/LPyzTAuW81doH+oFz5KJGWfIobK0Ho0WiT6yI7h5pKYeL3VZtbrROfL
	 jHVPxoKfoSpiL6iBhJH2f943+9ACfEzaOdffw929jvFz36f+FfzEeQjQEeGFJ8wETkGEI
	 lIaJQOH00CPZ94nreRJhK4M6aJXrxHHGYtD5yS0Js/44LhG9F07/Wa0o3jPdPC1eLm/Ex
	 iesMDBB/udI+4YqnYsYf722nMaPqWoqtq13d+ek1PF7rPO3Co4k4dfwpF3ecVGxGgaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+esYECdN/Rh/Pm2WQCMN2wD1ERBVEOaYgN6Tt4Wr06E=;
	b=De9kp4k2ZIGS3/Xc/wbZJYWjKHBQ5rNEZqIFfjPQhE6X++2cz+atMIHzHpLwEJD8rq5P
	 24OHLMlNPpKnycpW0M91A01V9bWZHOh4NWjb3h3dM/g1nl6SGHdrbq4mU51XldHMj9dac
	 FIRtYEgjFo4EUTdAuvthIYjPPZvV8CTHC470t2BD/YCAO2B6pc4jnXTy0jnXPI6pbxYIG
	 hWlcXpOP4pz/in1xt8XKmWjT9HQGzi6KlcwgyXxiRuhRcz/VKjqU5DG6S5OKa5zPjs6S3
	 bunYcEMLv0wWbEiFP5aApM630woSA3f9SzU+HzLWbgAY2gfmwCNH4hvxO4ApwkVVg4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797128657;
	bh=+esYECdN/Rh/Pm2WQCMN2wD1ERBVEOaYgN6Tt4Wr06E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ynXTShs09cPtDAxlyjkHAHQJSqQ6IOlH+teeXCWiptJ7zsSskaJlZDMoP9knsJYlb
	 8uNz+93WBIPkrhynPpLc5D7IMbXN62jH7jPLvECTGO5AvIGCJBiq1A2pJj1/nWa21V
	 yu/Ia9cQ51ePfUBRUe41PawQwkNJ/WxYuSAQyUvFGTq5f2ERBFIrpge88epdVanJEh
	 tZhAIBsrcBm35DbwJi1w2nJmoN3VuHEUsd57uXMIBDR6i3fCY0t7DZBqOVnx1ZUP3i
	 uoSrMTyOhpmbMATKuUs4HWc8l8Mak3uSvlkxV7H3YMi42cxxDOQv9TOybk3MCYWXuh
	 Onx86+OxiyoJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 430C54060C;
	Sun, 13 Dec 2026 02:24:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 667A4778
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4C87F6062C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fs5j5UBV9xOy for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4BE166061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=NRqQvni/
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4BE166061F
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:13 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jn6ZL4g2vzKp0s;
 Sun, 13 Dec 2026 03:24:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797128650;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+esYECdN/Rh/Pm2WQCMN2wD1ERBVEOaYgN6Tt4Wr06E=;
 b=NRqQvni/mjHnM/rbMeu9k9sIDfKiDQM26k/mOR+MJTIphfMMFyqrDzE/Try0WnGVX2j9/c
 VjffSD3LXn8BLhQeXV5HuHNKYe8Z3GVjqSKsvbxTN6hZVO/JqAUPmPP0SwkLQ4TeUK8Q4P
 QgGdTX/7VZ56kFyvavRaLuNO/rNQ6qb5YvqG1fh2sKQCERB9TEM25PjCpn4lrIPQIEo9FD
 da0d/hCYHptlt5xgYiDDozyaoWWSHEEY06GdgLJ7GnttqICC4U0cXj1A+et7ow3CXVhrVK
 WRS+s9B25jSCxfA4Tc0yR6Og2mcS3/fdj82EF9SZli+7bjnAtMjbMEQWGG9hvw==
Message-ID: <98e45b03-7479-44b5-a77e-a2163eb282cb@mailbox.org>
Date: Sat, 12 Dec 2026 20:27:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 6/9] usb: ehci-vf: enable the PHY clock through the
 clock driver
To: Mehmet Fide <mehmet.fide@gmail.com>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
 <20261207171029.3605814-7-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261207171029.3605814-7-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: r4hen3mwiyxqizczhs993ht4twczinqk
X-MBO-RS-ID: 7002ffb0e7742f7cb49
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:10 PM, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Enable the clock of the PHY in probe instead of powering PLL3 or PLL7
> up through the anatop registers, disable it on failure and in remove,
> and drop the anatop lookup.
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
