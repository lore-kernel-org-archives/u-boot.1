Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C671606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dKYQnr5Y;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CZpKY1bL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4930660B1D;
	Tue,  8 Dec 2026 20:19:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YEbqSTmQcVgN; Tue,  8 Dec 2026 20:19:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4ABCC60B29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761171;
	b=Fi7DYKEOjkRCMR6Y394Nc+frehHO6zkzInPYuOGXYmx5OFfIJeJlG4he/cpyyYMfULnW
	 uQzDwNCejukyyPan/GL6t2r2QSOEIgiGCunImBo6WsikoEtpQ4/HE0lTYb1TWuXxIvrfA
	 Y1lGcXPAi+bQpqKxRNCIwod2yNKHkZzmQof5oZ8Y+HaWS2Uh9ppiH8ret1NDD3vXqyf8x
	 uihdPeUWGNekU+RPEKp3yc5y1k1i7hErjTgRirX0JX/dRMzCviC4qLJxA62hM+8NtY7to
	 WXDBPpE+LG2C/o28qGLQhvALI3LyLyVXaE4h8/v+455m9JICfrYMUT17SWLd4/fGhng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NcWMsKjvAsbSrQBsqxIPt/pM3zo80xhSEJhpC2uJpCk=;
	b=SwIjtArpDv27+FMC8EF6vS2u3VHQiyA7pWcy3cM1RpSzwiPsyzPvj3qgx1Rp1Ik0uU4U
	 oqN9QiFHomRuSkej0qqNAPyU0acdZLxfRpfEaUn5m/qfd5FTvUxmo7dSDzELk4I+aywmA
	 XFXET4wxiSlJova12qXzDS/gwEMBVHy+4n4hR3vlne2AfVyDg439ujqE668LunivdpT9l
	 UhRFn0rxkYNRukdgYoPlxuLhzfjquWYC20ARJryLpQnxSs85csgzMriVL/uxEGPQli5fV
	 TWIPI7hc2IrRXVVhaZv0l95TwZIRQDN9rro8D/PGOVsRVicB4XanKxiuwrK6CaxIMJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761171;
	bh=NcWMsKjvAsbSrQBsqxIPt/pM3zo80xhSEJhpC2uJpCk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dKYQnr5Y6reXpYqJbmOeD8rFHsFh1sdJq8n1QyoJXE0UJ/sPGeKlRPDuyrg/H0edP
	 cPnYB9Oarv5pQaX2fxj17l5LeoeQVyu7XsR8E193RunkSBB4DeV621tGrFozjJU8oT
	 H6EZnBPFJbezH5yNslk7O3BwojxPcX/gJ0NoxTiLBbibw397RZwZUw2kHPci4yy9M6
	 k6yhhgej5sfoHHU/jfJqjYOaw7qQBtdHY7wQ7MW7LOsnt53WYjOFyzofudgSwIy6vx
	 ZukBUFJnvaDOAfPwuuOo0Kr7ASpIY0lZHum7uQ3ocREK+aLhNLWuiI070SN5dO7Yz4
	 thgXrY3xhf4VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4ABCC60B29;
	Tue,  8 Dec 2026 20:19:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 755982FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 65F424031B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 75jtj6Djyxbx for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F6F04033C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CZpKY1bL
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F6F04033C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so208523f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761152; x=1797365952;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NcWMsKjvAsbSrQBsqxIPt/pM3zo80xhSEJhpC2uJpCk=;
 b=CZpKY1bLswrvCEMz454MuBmnUzH+b+L1+WK2fBfFtg7Bomf/BUqTEa9AkyF7Kf10bG
 YXXDGY354Cx/toWGP+vQnTTdrq/gPHkx3c2X9RYrxrvfyTRsb9YPCEQwUQ/u//poovX0
 e2HE3PkLDn94KeB6XgselGWkq9JHA3F9IbFWfh0HPybMKQ2G4TptFhQyBAlhxufGRVdN
 K9mfvoWxquR8FoXRhABzZbIPU4PWoWgt1DU70UU1FhYcIJZss7yjPDidKjnA+swfDkMB
 IUsoiAEbXrqKyPzaIiKmkXrhhCRFjn4k4Kf+ANjeott+3m/LNWzV0Pk77QuDtC7pKQIC
 qZgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761152; x=1797365952;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NcWMsKjvAsbSrQBsqxIPt/pM3zo80xhSEJhpC2uJpCk=;
 b=lmQTrUx4fbAY2ecH3NvKlISRukvhh/RObPfzM456jWWEMiyJ4LkWkzm82ANFxavHIU
 1F39bNxgGAjPFquQxxZ6fNQ0ZWpcL334g7Aw+NPkzy9BTOzf5f2SMOEdBAAU97btTMbb
 yFUi7T2aXY0aH1JLTuP6j8RNInM4h0bz8DmuIKrs2BPR80L2MrRzDqLrhqEkMzsr3Eo3
 QtHH1ePDHAqlTZpu+CFNnIA/GyuG73CEo4A314KqHgY5Q+EItDCTd5UoXtgPJgcPKVug
 QLOhJDGN35ISR9n27zkNOBcFy/ucHTckvuNDFh4klOWWTnAVaMQe0onyXdEyJ7s0N3ul
 X6/w==
X-Gm-Message-State: APuU4Z/01MAV0KkdcIe6jRqrUZLQJG2/gVfVNZY8uJCXxzO3rMl+ObDd
 zuDBZq268cBW0F66JTTusICy1KvC284pDLKHnzWAHqLDZzS9+aE2otGLmh5Y+N9apg0=
X-Gm-Gg: AZFdTZesuTGnII+/GS8tCD51DK5i6isaBdWHoLvCQm6rkocAPJK31cdiIAkUamLgY1P
 uoG2NWVrUUCGLvvuDX8haDeNfDGJIqdqzL/wwNcu67gp9lee+Q5kyU8TEjFHM1Tue1vGj0uhNSA
 AiFhVGkw8qTW/tDuFRz4aghQavUYdFMfdTfC9EvwrlhFe7C25bROBTpYS+b4tkLdm6qkHyxTrPC
 Lc04IrBvvFB2fWJugBkpuix+UsVTGpcHMJMsab+dWW2B01DTEIqJW4hQl9qj1tZbPM6JXzyGSkc
 cSr3Cir9oc5CQ7pRMGLyBtAbDCfeIhCI9ibAlmqD51fn7yUVgdz9eDmQMtFKYPxCvxk71bsiaoF
 Ivm6vOnWaz5MjSmkvuZsGqmi6B0pFjHXrhKwedt79t+KaViWJTulgV5Ew9yDpzuAVVuQIgQpMU1
 0RnQqfWA07Xgr+RrdTRystasDhOT/Nlbp3rzbhF8p5dvd47+lPfzlr0T5gVp3dWoRQ++x97cqNU
 HsF8av7IXinv5K4gvOd1ddBBdMw7Fj2LSHhtnEtO7hgaWp1aG5MvtyRGc+ubDYLstH6IVBITI3K
 V3YvEKFEVfXRQcFJerAY1wjwUwdy0KlOBwiAZD/rsDT/TFXJDEs=
X-Received: by 2002:a05:600c:698c:b0:4bb:ef0d:80ea with SMTP id
 5b1f17b1804b1-4bc0ed14adcmr10003245e9.8.1796761152282; 
 Tue, 08 Dec 2026 12:19:12 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 13/13] riscv: dts: spacemit: k1: Support multi-DTB
 SPL images in Binman
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-14-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-14-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114181.720960.8428454395419052608.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=486;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=nVQ9e2oOCSZlV+BxOioAzQTQvF9OyZ6WoFg1kLvnOQE=;
 b=CXqbFwaPdOzrMYcViQTC9Lg3HLiy5Sv6+7/MCv6M/HKZPu2mM+sipcKZupmDN0hYaQr4Hzyp6
 YL3wSdQkh3mBbIS4vZpEn/dwKrSoZMykSwoXd94kIVuf3Rda47A3KYQ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:12 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> When SPL multi-DTB FIT support is enabled, the build appends the
> FIT image to the SPL binary instead of generating a standalone
> u-boot-spl.dtb file.
> 
> The expanded Binman SPL entry expects this standalone DTB, causing
> image generation to fail.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
