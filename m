Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E7E606A335
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PHPVd/H9;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=sMnd27zp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F388A60B16;
	Thu, 10 Dec 2026 16:45:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GPoYXYYdXbSf; Thu, 10 Dec 2026 16:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F3F760661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921154;
	b=gU0jsAzwT3HkWzQhNc0knDW0aqw8iaI/ev0E91JRORwIH69C0ovclRy/s6X1GLKO1on0
	 aw9q7b9hPBofNkkBUxMhCagh95TKrL8OL0kVdsjcqL9pMjfW7ACnc8ic7o0fK5G5oSoUa
	 ooeZyELcslqKRTQjEuol2fjxxa3CVb2ZwVa4qMrCj/lJDqFgj28yooGQVZbIN1weMU7mD
	 lixZBPwkSlzm293FA07J0aUpNiUJECgviu8c6Z5cG6/9eV5Qeiy0CwcgZvXCQ056otHJH
	 aBJmHwWDCTiUONglGZlTQDF5q6HjWLIRp/tDaABx+IRKS8ad6TFjoWm4/rDtmVVnIug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=MuC6qqxxU0c92R/IOEf1gS1sWzl3AkWVOpd2Art/AFI=;
	b=enZ0vLnjVlFn7EYWMNLe5614w8BcBgmFCfwwcij2suD1ZekCQbEtv/I0o3Dp4mkarQZ7
	 P2j6R1U3T4JovIdQktiti6W0xCI2+6hv2ZncyAJQd3P61OSu1w3xmxvGi41mOzuREO4Pd
	 ou5mLlQS96U68jPdLKJ60kA4ssbaEsL2UZFrWT2ygS2Uram30KeYn6SaqVugWyK2qSdz1
	 EqlOsblcplG4jb3rMqNGvb0Qn8WbT+Lq/kloiVVV+mFJ9sp6yNuBtXvaZ7ayMfBcSygmP
	 on1xp6Y2dNsLKeMFYNeulVTRv9Mjt0NK28iNj6OHZLZnJaukqRQHgUiNYzVlTGa2tIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=sMnd27zp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921154;
	bh=MuC6qqxxU0c92R/IOEf1gS1sWzl3AkWVOpd2Art/AFI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PHPVd/H9pwOMGD18CJOZkk1YzjRTSs1IgwURahaop76bInKcnFLS2R7PfLO0o/eFy
	 Uar5YPS7MPE8+eN5+SkiV4yfCFH6JjsSUDg9TmNmFPlft0/5Ge12qRFYVsjEnX4KNH
	 qigx5G8IAIaFXunQ8VSA9UhUfGT5esIfPo6kfqzz6HfpXzR11oTmtDzkaQ4AO5w5/g
	 Gb/1bBn3XudYH6VWnq+gyoKoD1V0QYnyhyzVdM1nbH067ES/Bhr5Nl9/LLGQL7VhrO
	 sEgXQMWUUBpgNwnkIzmqs+vh6EVOg0EBQRsTymq+bLAR7D8wTgQHLoYkMQNBXy8kR4
	 AlldP52d0w+CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F3F760661;
	Thu, 10 Dec 2026 16:45:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3AFD426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:45:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DA28B60684
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:45:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6J_1FcK-GzoT for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:45:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A9BE605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=sMnd27zp
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3A9BE605E6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:45:51 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ac798b8bbso9821eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796921151; x=1797525951;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MuC6qqxxU0c92R/IOEf1gS1sWzl3AkWVOpd2Art/AFI=;
 b=sMnd27zpxbUcb6th/HCwgso8sbD2Fjx9pamJYSB0Ul9n6wN/la9LfgjiIG/02APO+H
 VtrPsfYGYcbb2xyAWECxTxW1IifOwiuKs9GatFl/6aWUYzxtY2OVkmYI4jYa01LVr9Ou
 2gvrb4Nm/EiZ4obvERMlSnaBw8m68uwJQmiOc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921151; x=1797525951;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MuC6qqxxU0c92R/IOEf1gS1sWzl3AkWVOpd2Art/AFI=;
 b=Rq1VAAirQtt74YEzPFUFBt55W82sDRxVwNvNkd2uIa5ALZX1QRe33mkla9GRHKA7lR
 CtPxXXfAj6KrrPwfQfXE3GNe8Oh8blL0QhZNKnEbUThhl3Y4WupfBPrrLgeij4uAYVcC
 yGYVRjcaZIt3rq98fh1bwNQFs2B9RTwifRJ4WcriZAqOLvc/Vu94KrzHQxVTbppZyytI
 Nl6J95tIMUI5vKNxIaLmt8MufNMGQaLGosYKMYDhrEZlkUdhr+rnVZmCT5Hin/J+awHC
 gf5iba1LQLRceYY8zI1Dqog+Bl2+eRYfzkfh0uLOSD8m0pkfPIDyrea1ULFjJO1PcVcz
 WJng==
X-Gm-Message-State: APuU4Z+6eYKTPD+d8wUo397IZcG2Uer67iWaXb/n4vdzDnB59xBVeMq2
 KJ3jcqlinZynj+Q4Q9YLLaCK0Zy80XHty/qI4vhc2QJ0WXiswvA2o6zpfqwuypKAoAQ=
X-Gm-Gg: AZFdTZcVO4ToBFX5tyAzHV48m694JhGT7MVMJdEGRDDC6gfYP8vccAiQSuXPu09BN9M
 eipEd5WuY7JoVUVYuYrimz8cKzXP11bUJ8Gh/FBabJqO0Cl+ZGRKBys8X9YQbuL2Q+tbmvb74up
 Qx9aYg/7l3t10c1hRODB7LTNeCT4PCr2dZWOU1K09J1Fs1AE/E3gI/brY9KVbAPxPLCOt82vg44
 U2VJWDqOBgUB481BCwmAi0XPp4PrwHPjkwps31H0OJ2D/9+XTikLlrxQUAFv0TrFtLwUMUjUT8X
 DVTjg0pO16WVYm5nU1O34piHpM5AuUKvRB3TThqGM+FOyKc3o8H7qqaNQvmcdAYXaLD4Bv4n/v5
 QhmezN4Y8IQxOsRNHAdPMUuwLMtn+kicr5aCFv1DPzrvCSQcMAqH8PALofyk+6vFXFgBKvWYgbQ
 q6e8bDfT6l2CF+J4+ZsQH6L4qeBkzdSE42LP4B2zduFr2RSgsT1nMd5ZwMNJMzw/9T958IlFWnx
 7sBv1SW6go+Xhj3lMWbzw5+m415xemVzATMigapEO7qbeBya+81YXJA9DpwfJeLctF96i9OBFca
 EZ12Uwzg10n5xsBqmdTXKah8TsOYZMFiKQ+BW39CF0UftjWtxGXvq7czZCVLzAhZcRUuTz8o+9J
 U364wxxavg8ZPlHNJVzqlRsUq16O7V6ROjoEtVei4x6EjUeArCTISbI53z3wchtwMonmIeIq/y6
 NMWicMgJyIX94u9f6RHl5HSsM92SUvzw==
X-Received: by 2002:a05:6820:5713:10b0:71b:ea67:e107 with SMTP id
 006d021491bc7-71c295d0112mr3474517eaf.9.1796921150774; 
 Thu, 10 Dec 2026 08:45:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4b12be5dsm35332eaf.14.2026.12.10.08.45.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:45:50 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <382dd3a92d453acd509d28e84bc6663e@linux.dev>
References: <382dd3a92d453acd509d28e84bc6663e@linux.dev>
Subject: Re: [PULL] u-boot-ppc: PowerPC updates for next
Message-Id: <179692115017.2990711.18133621966113593072.b4-ty@konsulko.com>
Date: Thu, 10 Dec 2026 10:45:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 16:56:28 +0000, Bradley Morgan wrote:

> Please pull the following changes for PowerPC.
> 
> If the world build job is red again, thats the GitLab runner timeout, not a
> build failure.
> 
> The following changes since commit e82ab63cb18f9abefde245ac9757e112749dcabf:
> 
>   Merge patch series "arm: dts: am43xx: Switch to OF_UPSTREAM" (2026-12-04 14:51:52 -0600)
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


