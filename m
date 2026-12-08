Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9425E606A336
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jc9nB+H0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEW5+C9q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 740CF40752;
	Wed,  9 Dec 2026 02:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDYtGZL9lBp4; Wed,  9 Dec 2026 02:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9CDFA40A6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782671;
	b=ObJEpOXrggOhFf+091UxbnOrspi5rkR6DrLDE24iOc0/lAzfZ8rrz0Ja7blkVu30JoF2
	 Trr7RNRJK6IQzQxLe5CoBn3fxf7AgJMvdhaZ06TOksSKfNm7Rz5ZMApHfgXlABw06WWeQ
	 ejEhwjCGs+Q6i0r5bDQqySItD3hr+CQ0H9eJ6Qvo9UCHkywJFPGvNHvR433qL+nSnJ6wx
	 3nsK1A9vDRncK7ElRgni87blSzZrhLnS66B7tDsZ18GmMpCJR/KxyNdJJu/M0Cl+Rv7WD
	 gGGz7LawaO6bwp5stwGhu37IRf8Cw1up8WzGBkxQWFXmwFqlpawT+SsqR/i91OPALlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=um/ZVcX0gFvoXArT0Z3zV413AfcxmSMB8iWrONJQvVg=;
	b=m5frhT0NwcOdarEMnmIAhApq9R0g8lm0Y9U8tdb+aRTo4rQrmaGmfVJH9qgjUVsvCi0T
	 Lis748j9yR99v7Cm0+wEnY5jK+2twEliUWUVsO/nazDAgFWA7Pyo2p8p8699VIePMHXDN
	 aSTEEc3z8oNed5D79w6XYs+XC01+xeGANULKNS6qgpmMJu+Wu7qPMKgIhKhJZtDRNpdls
	 wvrdihlyLk7FcDlT8BHi+FUyj0m3z75477l0pveqd+5PtifQKDi6gTXVEpmSY7SuLQE52
	 9qjNW8Z0OsTRpPbrwfaxRLQ1DbPHt3XC5XDsRrvfUbcrskbyTDVRhtkrAZWWhgquZIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782671;
	bh=um/ZVcX0gFvoXArT0Z3zV413AfcxmSMB8iWrONJQvVg=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jc9nB+H0SKuKHh/dbVbBIfETxm8kFjpAX1hjaUcuPO71L0IHjd9qaH7UeZ+PgyNhV
	 kei8bsFp2uHqqVotpkmrp26cylcQ3m6rbSZXF8amftesXGRmKoYUCvId4akeRIpSrU
	 vVUZ8tVXtP02R0/KOy6a2A8CspdcafOjg27ty0VW8MOyAF++MXetoVDhq3BEiyJD5H
	 7HsZSmh0wSrmbJm2Rgav8FU1y9EwqR6ZRImZ4tAVSvzgTt7se0eRahyvDjiOJ8cGjr
	 1RccTEU+g89lb68ih5sp7fzLfWyDEgI3sn0ucNeTyLaT75puXx+s+6boiNmnqPZ0lq
	 n/dVHtZ1I8CeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CDFA40A6F;
	Wed,  9 Dec 2026 02:17:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 171F8317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:39:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0765080D3C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5SeRqZEHhmFJ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 17:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E8F1C80CCE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=niklashjh@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gEW5+C9q
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E8F1C80CCE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 17:39:40 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b4bd3d98bfso28012a12.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 09:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796751578; x=1797356378;
 darn=lists.u-boot-project.org; 
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=um/ZVcX0gFvoXArT0Z3zV413AfcxmSMB8iWrONJQvVg=;
 b=gEW5+C9qHZqkpU2sINJobE0vC3eQnFVT6X4oUmBr52qhCIWq5Vtxw7lWkWvAP6gp8h
 QUINn50+zhNpkVvd4m+awutwAw3OaLveCsJyjRCyA+xn2Ns+uNx0sPCNEDir0U47WvT4
 xsNy3VQOgzVTFlxGg62csLKajGPRNiQbk7LuKgkp06JgGWwRp/Rkws+a2GL1w1SZamHJ
 Y/72FNwRFClnRgHq8PWjlr/Akm+vRUJLytR2QIhd7BkLA9LrJXeI7MFO4RWJVyu+T+oq
 3aWZ71feyXP/akr0XQBfeMsLof4KKER9fpVAqktvNlqF31bGCaz7TeSXSD8zh3O/3gPn
 Xc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751578; x=1797356378;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=um/ZVcX0gFvoXArT0Z3zV413AfcxmSMB8iWrONJQvVg=;
 b=U8nOaCnVXa9UC+XB3r1Qt1r6VNJ0hFEBnBs5snDRTxeSoqH2rYqeCydrrs/AWrLlXw
 +Tv92qaeSAi/UZAjQeQR8opdmb1YtMkOaELSslDty6LQiERmKCbGlL+o6vQYlx0OKIuS
 a8Th3Rrw9Lcgv56iDdxO7Md6FkFz/OjG04qdLOjNJ/iJILfbpaZMxkIwTdRPpUAV4YP/
 gineOdfhQFZF/UhR2C8xUeS1cgai20Q5TzsMJnY6fsg7+/qsdJpG6/GJ7VYZK3EEW933
 G7NNy0YYWi1hbtbGnShsqSY0SliBOsWRFYFeIFrIzHDd7YjVcuwez22Rb0xgP8S5Pqxj
 hiMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG8wgynhOrxmLC9HZMcnOlGvwMf+8valE8yfeUf5QtI59WZDf6H9EBTB0yLMuGfklsULgrGdQ0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF5cjGcAH0rwKlyZXRr2uuQ1M4iFW/QCRlQ34L38Ty4KXwZHEGZ
 A8Ir+4EJo/tSRIg5I+ftjdbMYllH/4Tis3iVuVExgzmnx3omja1QLOlE
X-Gm-Gg: AZFdTZf9B669/7gD5PLXfz8wSeNkPP16Ve16AcsGl/mB14p99inH92zWfc48zNnxJb+
 +mvPk48Fz2AZZK3QrFlyMlijcmPm+xTECfjIUeOhQALVrsWgiXLD1ufsufJJD8vvlBxw+JOyEhO
 slLjrENTMxWf62rKdOUUaZCym1aH2EFQOJhJ1Rytn2vtRaUo3M92RmpI4L7szRhZj0eMdCjzTwS
 HhU+BzcX0J4trTAOKQCZlNZFqlkX+zdPTcdcekgexq4q+1P7edh2/9dmHzA+pPw9Mx85hERdWDq
 jvDub8fvmJ99sHCCkthLnJoiSg/7v4m4PvnnJgyrTE1tImPR/6VXVIa/Ogk/wn3YzKP055iDDwn
 R4SPrit9M8ihMI42R2pfRg7ibirTOBU4RyK9oQPgK4BZzK+AWC4BnUnWUifjPARe6s8FDKwbaAx
 I2zJPPhOW5K+moyoPATphk/V7i4QE1ge2BXDhgXidYAxN7HY7bpshJOtMW3cWhhxZbK2F5GehwF
 7jd87rZaCACvq16q1tDP2t/qQbUr54Uo/m3zOp7Szij7redQOQXWU/oGi/j812H2DgSVeiHVI4e
 3hImkM5W8rBWYZffc4rcyuIYALTnqf7z3g+8Dm6CnDl1oLwq6OWzvdZATiurjwLL2Zl7kyqHqj2
 xM8GqIa7v+Bc2TVv1252w+mXpZQJ5bLESMQxyReI=
X-Received: by 2002:a05:6402:eaa:b0:6b8:8328:8e66 with SMTP id
 4fb4d7f45d1cf-6bcc1641987mr8049801a12.7.1796751578475; 
 Tue, 08 Dec 2026 09:39:38 -0800 (PST)
Received: from smtpclient.apple (136.79-161-109.customer.lyse.net.
 [79.161.109.136]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4319367a12.33.2026.12.08.09.39.36
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:39:37 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [PATCH] pci: pcie_dw_rockchip: add PCIe reset configuration delay
From: Niklas Hangeland <niklashjh@gmail.com>
In-Reply-To: <20260814-pci-rockchip-perst-delay-v1-1-dde1904d9b87@gmail.com>
Date: Tue, 8 Dec 2026 18:39:30 +0100
Cc: Simon Glass <sjg@chromium.org>, u-boot@lists.u-boot-project.org,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, Peng Fan <peng.fan@nxp.com>
Content-Transfer-Encoding: 7bit
Message-Id: <A559ED16-DCFA-40F0-87CC-36326040ACBA@gmail.com>
References: <20260814-pci-rockchip-perst-delay-v1-1-dde1904d9b87@gmail.com>
To: Oleg Kombarov <ok563595@gmail.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/14/26 3:42 PM, Oleg Kombarov via B4 Relay wrote:
> This fixes PCIe enumeration of a MAXIO MAP1202 NVMe device on an
> Orange Pi 5 (RK3588S), where enumeration was timing-sensitive and
> could hang without the additional delay.

I see the same failure on the same board and drive, and this patch
fixes it for me.

Setup: Orange Pi 5 v1.2, MAXIO MAP1202 NVMe (1e4b:1202) in the M.2
slot (pcie2x1l2, max-link-speed = <2>), U-Boot in SPI flash, no SD
card, no eMMC. I tested with the Armbian build of U-Boot v2026.10.
The patch applied with one changed context line, because Armbian
raises the retry count from 10 to 25.

Without the patch, U-Boot hung in the PCI scan on 2 of 2 cold
power-ons. With the patch:

  - cold power-on (power removed for about 10 s): boots from NVMe,
    3 of 3
  - warm reboot: boots from NVMe, 1 of 1

Linux reported a Gen 2 x1 link in each boot.

On an earlier build without the patch, I sampled the LTSSM state
after a cold power-on. The link was already in L0 before the PERST#
release. After the release, the drive reset the link: it went down
at +50 ms and was back in L0 at +52 ms. The first config read was
sent at +0.24 ms and returned 0xffffffff. With this patch, the first
link check comes at +100 ms, after that window.

Armbian plans to carry this patch:
https://github.com/armbian/build/pull/11697

Tested-by: Niklas Hangeland <niklashjh@gmail.com>
