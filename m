Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB82606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hbp258FG;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LVliE+sO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43FF16083B;
	Fri, 11 Dec 2026 03:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K2pHg8xg6BzR; Fri, 11 Dec 2026 03:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 85BE460670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796958262;
	b=VEk+ijUnCxffwv95Xy9ewjfwBiUU4G9EN9xgbDrqi47WSxOvDyarAucubYlvIX7lVuQ0
	 qPLBEo5jAqnRkHuFI8vbrxjFrYQBqTCCqTiWJmg2OeItSa5QRnzVM00cKa9Bjl0AKc1Tm
	 mpngWrWWN6d5e9YooFapz4F5QKun9K0oBjXpDjh/VCfXPUE9Uk+1zUaP/XkR5ie4emEwW
	 uivkKUWmRD5i+0AEQRd3bEOsxwdD7swBJpdgDf1KBYRplM4zKcRh2ES8pZNIogaXxdFLi
	 yszROFgu9GXfyTAb8Eqn5Lq12GerPz749HUhTt3LKq82xnK4JJOYoBWfnqIkZ8lcyyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796958262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=whYdSzoBJJ1KJszEsV59sJQKij/yvX1PZiNOx6Z7SCg=;
	b=a4Y3Cu4UTCVib3p657uZOn71daMetSLO47Jr0q3adpaxCwuKhjIwAzBu6jNNsMlPG9XD
	 yR8hXYjuMNIFPf/SKv2cF48Wk0piNtu16JtLoh07hPOu8RaMuTNspHHXIrC2XRxmY1gVM
	 vthvLM70B7ne2oYHDciPvUQPgQg0S1bPMa9VqdB+70j1bFs5SBWWzvg5ElLBAx+zKpISv
	 TNl03Q2qL6eXJCONeE7SNN0a6aVrFhCEF8R2WOCgskzjuu1Kotdcnk8KOiM3QBwc33VzX
	 X/1RkmEUYAq9xB9HpoE2idKEeTVQTBe6OfRFgexPc1sJUo7cjjN6HJ329AvnWlhE5XQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796958262;
	bh=whYdSzoBJJ1KJszEsV59sJQKij/yvX1PZiNOx6Z7SCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hbp258FGakXDrT/RtqKAcXh9wPU3apfuCUDFB/sekS9l7Kl+g/joRR/o0W7M5xYk6
	 IQb5UH0iMwb2frQ/8MGGpFacaBoS60eAwNA2DYTPS/aKB+3HHJGarrlXAugyHjnDGk
	 oMQRGTbbPfUXZhyqN7AI8k9835HbVoGffErigKkYVrvkQadVrpEYIpMomMPyiX21Gr
	 gJcDDLTU5e3kyaiiHlV5WVkjhlnG0V0cZvJRqI5wz4vdutur9D4m4byvMNMXIR90Vr
	 CHPipnJK+NAP4rt95gueyFiMdaK5H5rNwJupwDAIc3BTx+96HgUXeweGWvyQb2/U7I
	 sbXDI/qgGl16A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85BE460670;
	Fri, 11 Dec 2026 03:04:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4205A325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28ECD810E8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hr7k4965zhAn for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42777810E3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1232; helo=mail-dl1-x1232.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=LVliE+sO
Received: from mail-dl1-x1232.google.com (mail-dl1-x1232.google.com
 [IPv6:2607:f8b0:4864:20::1232])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42777810E3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:19 +0000 (UTC)
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso1362938c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796958259; x=1797563059;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=whYdSzoBJJ1KJszEsV59sJQKij/yvX1PZiNOx6Z7SCg=;
 b=LVliE+sOS0cO3V6kweCa/khSCIbTa8Yv7u506/PtiH69XiluuJqJPtZL3HehjPL5sH
 w4hG5OZS3k/Hp3zveGzHjSFfSLAaojsjv/uomSp7qw/dMIlKluvO/JeYxH2eD8DmCSJx
 oaSjlhn1LkxJP+rCJ7m6p7J0kXXXtU17O6V+lcxHFf8Gz1DdHuZmC1WQ2rf+TKwIvszu
 MAUeRzx8XrahRaekmLgV+dqldG5FaaP7/A6dX4cdeqWZXZyYaZghG/WJEQebYQXcXf34
 5bAU4a2T3cGHuKHdj7bbvboNznlMkIPm8lhpDVXFmO1YvgAN7kTPLo7plnWWVBwCdiBS
 D2mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796958259; x=1797563059;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=whYdSzoBJJ1KJszEsV59sJQKij/yvX1PZiNOx6Z7SCg=;
 b=oGBaRrobrOEV49tbK+5U/DCTXy39qbojddvDqj8ooJJ3OCwRk20pJOpb44MnNAwR18
 jePKum1XmrpzdOOxvLvVi37zpmlRFJvSk9kOyT4ZC8s+EgQ+/jZsKHUy24oilKycAMRK
 n3cu7Ew2UgFHPv31O2K0rdQ66sunL8ieHV+jViMvBZjTuO/rW29DoOYc7S79Idh9XEUJ
 L5s/0TEBeoikfGHawUt79E2zFYc++dFgkfopchlboBGgs6dAGllD8fEY29hUCino64JO
 4vMj11FEzw1kVVK9mqZMGD/E36ZTMaD1YSwUGLes3HW+lt+yeaIVQLS+DLYfBd8x4Dxm
 oPnA==
X-Gm-Message-State: APuU4Z8dmbhMBeXaUn/9uGujRNgbIWYkR+Ua1bGpBLm52syuk7iA4iPi
 W4ZkOfXhWO5kDSpIP1yatKU8E321Z3OFKSl+5D1xb+RyJYnoNiabNU7jRQ5Zo8k+FNqf9UdUByj
 FcRlmY2tYvYCvaDlgEG68/87pZ5Qj5GVynyYtBNvT2sQrtKg/6Z61XUXN5PGxvIhNFLnxiYBN/5
 pgECEy/kIdp56Tm3TIwGw4EV2oNeYYuXiORcv9/cbJpP0ZZcBlnsnwuo/5
X-Gm-Gg: AZFdTZfazFOq2eNkejP9K92U2TPy5OiX9z1UrtRiWIB3/w5uu+bXmk9iBSlFGdfhg4A
 6v5uV/X7g6tKGQvx9aPhBWeFS2C1cPed97jIXAyAJYRDan89uUoDd7WZS1lNGwCaoaocDOhNkA1
 UKrBZS0UidbQidb01OR3a6KheaYvnSUZ5zC/OfWK1PXmhccvPDHGFV4VYRCcYvT9l14fFoKnU0U
 NLxGxUlTHoVcIjyXCOJmC6CoHdJkiNg4O8ypDEduKGLnAouo9P5SYCQTKJEoR90tejVtvthLVKD
 IgDXVtjHPkXQCsEDennzH8DqBguMouSzR9dg5wmmZEbQPOhXfoX8BXersI49/f1jdZzwUdf0c2e
 uFQg5u/LoogJvvrtkNE93kl0GJ2zqo73AelM+PhYINNpBiJnAR1xubCaWZorj0MC5UjJoq2IYLd
 U3SHXvdZ2qsTIZEXSLXeLupxCWPwIaSsx12pkQfGKIYMR/aifBVmv/4RpaZcd2q0IszHHx+8NfT
 DI6UbwNKxG0mNzbobCO1BgNrYgvesoWv8yPSlDcrbxxZi20AyC59pHMZVnIUiAnrOf/kDYOjx2D
 0f4tr4OaJghSk9bhHlZ+h0jifJZbRwKJAWXaVMpWixnG
X-Received: by 2002:a05:701a:cc9b:20b0:1b5:888a:a1a7 with SMTP id
 a92af1059eb24-1b614da1f36mr1251722c88.19.1796958258863; 
 Thu, 10 Dec 2026 19:04:18 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618bef6fcsm877875c88.5.2026.12.10.19.04.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:04:18 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org,
	Dave Klotz <DaveWK225@protonmail.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Eric Chung <eric.chung@riscstar.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, u-boot-spacemit@groups.io
Subject: Re: [PATCH 0/9] pci: spacemit: fixes for the K1 PCIe host driver
Date: Thu, 10 Dec 2026 19:04:07 -0800
Message-ID: <179689878626.2819196.17983623116624971945.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1790975598.git.DaveWK225@protonmail.com>
References: <cover.1790975598.git.DaveWK225@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 02 Oct 2026 21:30:32 +0000, Dave Klotz wrote:
> Fixes for "pci: spacemit: add DesignWare PCIe host controller driver",
> following the Linux driver and the bring-up order that works on the
> boards I have:
> 
> - power the slot from the root port's vpcie3v3-supply (the vendor
>   k1x,pwr_on property is not in any upstream device tree);
> - keep the PHY interface in reset until LTSSM enable, and soft-reset
>   the controller before bring-up so a warm reset starts clean;
> - check clock, reset and iATU setup errors;
> - report link up from the SMLH/RDLH bits in the link window;
> - leave the link speed alone unless max-link-speed is set, instead of
>   writing Gen1 into LNKCAP and LNKCTL2, so the OS can still train the
>   link at its full speed;
> - drop ASPM L1 from LNKCAP as Linux does for NVMe drives;
> - set the link width from num-lanes;
> - keep the probe successful when the link is down (an empty slot), and
>   answer config cycles behind a down link with all ones.
> 
> [...]

Applied to u-boot-riscv/riscv-fixes-for-next, thanks!

[1/9] pci: spacemit: power the slot from vpcie3v3-supply
      commit: 3deec33933ce55d7968d539687eb6e274afce9c6
[2/9] pci: spacemit: hold the PHY interface in reset until link start
      commit: 713ff1f1dc599ffbcd3807436fb2e8a605cf9161
[3/9] pci: spacemit: soft reset the controller before bring-up
      commit: a76602a4af895fd6af1df839310ebacb1c0615b2
[4/9] pci: spacemit: check clock, reset and iATU setup results
      commit: 6cbca8c755228548c80016d9f7e6d348e72715e2
[5/9] pci: spacemit: report link up from the link status register
      commit: 7724f3529a0f47f03527fe2c34d4f7158879c088
[6/9] pci: spacemit: do not force the link to 2.5 GT/s
      commit: ccc810e6cfe07ac428468aadf370eee8315bce12
[7/9] pci: spacemit: do not advertise ASPM L1
      commit: 74df8289b860fe4e469e6d19f49dac4411b540ab
[8/9] pci: spacemit: set the link width from num-lanes
      commit: 5c3e98f7d8687745475cf2daea650a7f6e412d94
[9/9] pci: spacemit: do not fail the probe when the link is down
      commit: c348776514c90ade7417e9511bc9f8a3c802beca

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
