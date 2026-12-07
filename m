Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2F606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 23:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RAnZZSld;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MwrICtd4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6276C605F1;
	Mon,  7 Dec 2026 23:06:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JkQFz9z-6GNt; Mon,  7 Dec 2026 23:06:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0DB560659
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796684779;
	b=YOsNyxmXluirE8SJajgVS5K232yQDrBcjg5IVNKuYlzuMG48IB3VQ2+O/NDjj7hrZpFg
	 mepMAj7+thZMVkM9mDtTn05FCitIe1ceBWT3zwI9PpBkJRGiJseSUGSqiET9auXAgAI/3
	 6xHRJiKiUSGYIpY8BTJOQXdDVHQ5Yp2owtmFH8AUBUBovJE3mDNr7YdNg3/8vH5uunBes
	 y+VHI0MASX7OQbM0UMApmpdqKOou61fUeNrhO67aoU44Rit5NQXfkXxKkr+l0iJg/qDiy
	 S6JQWVfI+wCvkJBQNdb1FuIuZ44aKr+KdTKlP4tULcm3VlymVGazLgDKI5hxxFxtRuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nTxJfACLUHgu4z3ibKQG+Vd2E7lN6jfkOZdIzWeHpEQ=;
	b=HtChrPlfLp2B5AWBHvFkP7acc54N0G984YIm+0rIcp2GW3MfypN9kb8l26ynhcpRglpT
	 QBlayDK0vr5t/ktzHEpsYVUU0MzmlQw8IkL7RkwPKXT/fiPZcTI3Qx4bq8P6kOxr4QFxC
	 8niLGQz4X6p/CTlTRnXUK0mu1nKmogd2NNLof+fOHPVSvmiZJ7iYFBzIwr8iUS1n0Lbnx
	 TgUIJdxqvAcwX5B5ezBZos4J8d41eWl3ihfkfZEJrhZWd2AjlpBDzVliEHb+HsZBPAo06
	 34ZlyG1bJv+b0mEApg1q2Kwjgn0lgeYw6UC9zZrxeg7kb+tp8RsLdJ8UtY6TEL1Ggqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796684779;
	bh=nTxJfACLUHgu4z3ibKQG+Vd2E7lN6jfkOZdIzWeHpEQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RAnZZSldEY4jxK7ZVsAVNPlAAp+Mvjbkp4WiQSteAUctfyksIgQiFPtQBCQelwam9
	 hyT1xg42qnDOpcIEwIi7Bi6224fpUpMmVULEdJT30FpJSkZJZu8eCgvdO/e0Rserr8
	 CKRqPSFCWZpUi6GWyJLhYdO5+Nt8RvGkUqZa06F+AjAlcswPEtixwgiTCn5uyY4AYU
	 br59+vhMXsF3Xsy6gQ7r3csFTrKib+etPRkA8oNUjwEQdNDA+Fn42Es/xxg4eF6sHu
	 C9qp7i/0+ZPrCLLuZzd69vLC3HNniorG0LfurxjKV8Q/csRjcbtyGAecPRAN2NmBpj
	 lbHmXkPdfuI2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0DB560659;
	Mon,  7 Dec 2026 23:06:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07E8B109A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:06:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EDC37401A3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:06:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5H3YyfZVhf8q for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 23:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DAF34019E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=MwrICtd4
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DAF34019E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:06:17 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-862b3938d98so1971099a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 15:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796684777; x=1797289577;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nTxJfACLUHgu4z3ibKQG+Vd2E7lN6jfkOZdIzWeHpEQ=;
 b=MwrICtd4eJHFVgxkf7r67fEeIfykamY5rA1s5afOYma0lvnPlbw96N5Fxm2NnOlVWH
 eH62DnoHf+/DAROQA9iDIWOJMs+sdBKKSj+xAgcczSp/2TQiTLiHw2myglGIbAXeo7Ql
 m1+jGS/+zSh7TIGao043Wzf8eoTm3z/W7K1tKOjgm75sCibG7vJzcqFgQ6n/faGCs19X
 GyVoVE/j4092RwN+r303VotV3m2PiNChSMqMbmBFopwsPcGT0EU5ez7p9F5h8edRiUi8
 3DjJKDA4GlXBJmRlPRbX+gNtkirsNLhiI5+J2HGE0mKH56VdKe9BwjiiERO0+nm6BCg6
 epkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796684777; x=1797289577;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nTxJfACLUHgu4z3ibKQG+Vd2E7lN6jfkOZdIzWeHpEQ=;
 b=abdK/uci1N1+uqorst15GAfPvr8c2KGKxKsde9TMF6hn4u8D58dNgti3Dkw0n36Lkp
 EIROb2ZS3YpgEzmWExcyUO/2DPhNJchLBCR4jphiL0lGtlyv943rqQS1ngpUikiW7Nra
 W69Gr/C/o8kckzb/Afj8q0+X3B326XbUJLZ8NTZPKLPMeijaZC8/J/aC5ESIKKQVWdTu
 mP1bzty4VFUgM8tfIU35cus4MNy5hcWkAX3JmkAo3oEzMcbTDumFs2l709pIuQnrY1VK
 466Sa73ujDBCPsxj1WTYtpVc9rowTr3vB4CemdvSxsbxlfcF/uuesOUmBKILet1nRY/N
 oP8g==
X-Gm-Message-State: APuU4Z9xFJm8uZME+38QGdvvSjUo7BMiDVmv/MhJOJQkYUGJPzf1QZhn
 4/peTWm+JgcB8dAuDpIt6JhnsvoLEXuB4l+v76l2Bp2w52av6nFtuGs4jMWRFMYMHV8=
X-Gm-Gg: AZFdTZf5C/Zza/9VVgRgThu9SqcMGT3mQmGkOXMJIHwsSzKFmY8M7gD+y23IbcJQ58Q
 YPQQVPC6CTVRXaAB5sQkPZf7Tl0pEEodhD3bX2YUxsyP/Uc0Vbg4+aybIpfYkCpmdE9umEhnIFJ
 OBoSDWSg8Qd2peDTrrpEWIv+6E+NtOpydP6KUXFdjMyfKk2BUirBrViWzJ85K4HNNBcnkuuKOow
 lTg6hzCfoMhGsjfV3BUOsF86L8MH0o3SNr4ifcwD2JUxtyVc7etGs8ccPMSYaOGGfIDCWJNiqFZ
 F2nFPFgp0JH++a8SKNt0rT8NlQJm50XWpaQpb5je196KMLIulvnvvQxbT717S6vEhnWyw5LD2Om
 EfC85ViHds6cjImVCVG5DxQ6nvl0JVLJhxwV/gpLPHIro3TtYExX4czZJyFPI9Pz86zSPRaHy2s
 rGyAaL/F1oyS/Ct4bWDspmk9tmCQHtdLXeO++SI5f31GH57Rm5fD/fYf7HBDb/3zjLRDWIzhvn3
 3KoAqQKBDPaeCQPNADmxf28Pnzdy+Y5pKhNw+3J2SxXftQOCCNSahZoD6msilMPAKNoZSA9mKGk
 EKli+NAsYXFusI/UJ0vGn+FjN79pDrzNfSs=
X-Received: by 2002:a05:6820:1381:b0:71b:817f:63aa with SMTP id
 006d021491bc7-71bf2071a4emr9824120eaf.30.1796684776843; 
 Mon, 07 Dec 2026 15:06:16 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c1443901sm8496912fac.14.2026.12.07.15.06.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:06:15 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: Tom Rini <trini@konsulko.com>, Macpaul Lin <macpaul.lin@mediatek.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Julien Stephan <jstephan@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
In-Reply-To: <20261116-mtk-mt8189-tfa-fdt-v3-0-ca423d2d8038@baylibre.com>
References: <20261116-mtk-mt8189-tfa-fdt-v3-0-ca423d2d8038@baylibre.com>
Subject: Re: [PATCH v3 0/8] mediatek: mt8189: apply the DRAM description
 from the bloblist
Message-Id: <179668476105.2113561.18264327659600431182.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:06:01 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1503; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=2UJlcDbBY3JVe9GOMv6H26OmZbrZjuz3d0/anVWJYxA=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFzvbiBwWnKB/vEReh8UTnxUM4RoM6vUwtqhBA
 ZeX/HlFOVmJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxc72xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AjesH/3lPNMZQ5Z8SH7CWAamUZpvFt83r9+qqyZ+nAhp
 jl+czty3iOouENXlMoYEW2oqZ7nfomWh2AykdoVojDceStVeNI7VU/510bXMxztQwYtx6c75Dzs
 cgMTAPrrlZIiC2U/jHPk/8IdWoSdvZIIzXdYo3nRiIwkT5k/6sPCpiqJ6ns1uuuAzdFOiPpxT5k
 iCk0CYOjnG2ssOoHb+TWxDyBIjWeKkX3EjccsBZ7l6lGlUdkhfbMLn66x5pG9H1DfClHVL81df8
 bEC3X88sOQtGfLHuGkqQfHOh+gD51Yb5Kx2PicgvupVyFLlGW00yc9dbBh29rc9WpUxzsuHEXMB
 eUQY=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

On Mon, 16 Nov 2026 16:32:41 -0600, David Lechner wrote:
> mediatek: mt8189: apply the DRAM description from the bloblist
> 
> On the Genio 520 and 720 EVKs (MT8189), the DRAM size and some memory
> reserved for the DRAM controller depend on the DRAM fitted to the board.
> The devicetree built into U-Boot can't describe them, but the DDR loader
> that starts U-Boot SPL has this information.
> 
> [...]

Applied to mediatek-for-next, thanks!

[1/8] bloblist: limit BLOBLIST_PASSAGE_MANDATORY to U-Boot proper
      commit: f3e57109e0dea6ecf69ea1349725ec196d66e861
[2/8] spl: add the devicetree of the next phase to the bloblist
      commit: 73d2defbf0b79c728ed95256921a6aeff527a93b
[3/8] configs: mt8189: enable bloblist support
      commit: 4b4968924c137f5f3b146105b3d33170937a53b9
[4/8] arm: mediatek: require the DRAM description from the earlier boot stage
      commit: eb6430e0ed727097d418d9227eb5b0c47ed685a4
[5/8] configs: mt8189: pass the DRAM description from SPL to U-Boot proper
      commit: a4d8abbfb4fdec9562ff6562f14a100dacf41b02
[6/8] arm: dts: mediatek: drop the DSI reserved memory on Genio 520/720
      commit: e8a8fca12820b52065cf907d899a50b4d1fd468d
[7/8] arm: mediatek: pass reserved memory on to the OS
      commit: 6c45e3788c180e43c282eda9400208b2fb90307b
[8/8] doc: board: mediatek: describe the Genio 520 and 720 DRAM handoff
      commit: df2062439688f7e6f4ecbfe6742a7337f39573f1

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

