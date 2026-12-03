Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C567D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QVidcwFt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWuQ0C16
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C37358667F;
	Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hTDkpOhHaQAO; Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD0A58669D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340427;
	b=ZbyHp/z4ejDETociIi13S52xzzeHLMGn1ESMb6l0z8iFsvRtbQj+zrCMsT4OxTcTk7s0
	 5e5dS9d4M/rHSM1JVOsYwJs6nrfPA4yn7KROdC+kSi444yyQjPPMRwtu9CNoGFnefrx/k
	 Yr8DqyMWtXbyihgq8JA3YhhXva+q/Zhv5NV/V7hloJVkw00/0YUEIvnk2Lw6UKCQm9+/R
	 ZLO22jiqv4nMDfFEmoFuAZIVlskvu43oOVLYpaEVGPY+rScyfvEqkLUkK5LbyGYI/7gtc
	 cce+jIs7AQproXSiMhJO3FM3wndiY96hxTracUodFSb0/hR+KbsJyxPP5KIcLjvJLVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1sjIcUdYbR3EMtqbomprnVzGHcxSXSxeDZ6CI+soyJo=;
	b=gPBKdHXrnifa8/tfVUIvJpwFmSUxIoetnsTf54y8DchY7qxKzLkfOW2xp++tY+4EZtFv
	 gGtFkd2otX/UCFX9+aOESPMiFflgbwuGwmMkh4daTzMP/AtxouGdsgafjFoiTRDjHLo9M
	 J2+v6H9jzWxiTAAzjr5m/8Qzm74LGy9+uRrD3TfTVGonz7+53qGZM2Q4OP59hj9SqXvxU
	 BCMDjqeLafxhReGIo/mA7R6Eq3AODZ17QP/d/6r/GcxY4aIYoNofjPdA8ml5/jffwo9JC
	 UNbKWmAG4RTxo/ldjwTU2As/3H4z9vnAYWA79eHZIK8xK30xAT1qAcWFF2gm9ETKVeQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340427;
	bh=1sjIcUdYbR3EMtqbomprnVzGHcxSXSxeDZ6CI+soyJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QVidcwFtMjBB2egZJrxHutqiVzHvdXx51deoM1cg7ZzIkIyy8v9HrOAPrfiEsjvx/
	 0PcDX+CtlNm9LR50zKg2nZBHvTTmng1XciFNVdnoQuyMM1U8Wq/8XMwk9NBTTy3o2Z
	 xNVYYq3Vi9g0gT/eMAkF+DtgeyCGq2uKQW15dElIggg5u0IyXCb8bcTsBzLhoy+hr7
	 Q91W2DmH5AxgzDX9EirjqK+IGdJyhavJAmwwnRPMIf+rm5c7b3xZFwZrxIVhQeagtu
	 fhZx3cvSlXNs39BN162nvlLLqTIHn2kHRoUDKEZyXzQkt+AxB37if+DPzr9gBynDk5
	 5xzlThMU9HTZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD0A58669D;
	Thu,  3 Dec 2026 23:27:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95239932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86F74616CB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T-ry2xARWeUk for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 909CC616FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=pWuQ0C16
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 909CC616FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:01 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-702fd86d674so224919eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340421; x=1796945221;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1sjIcUdYbR3EMtqbomprnVzGHcxSXSxeDZ6CI+soyJo=;
 b=pWuQ0C169F+1yIH+4qN4Sy24xu+/WNBxAUtjTn1lR/tYGvvSM+cikh5/WDhG63rswI
 XOSzk+403s8MUXE91lj55IWxS477X6rOER24R8x48pWSNXHF50wpQhC1/6+iXuZ1VJmW
 9lfTSX+n3ZhwlRGI/ubcvMSZZmu3MZlrWpIiIbySbOvphgeggsuWg8jAmvFbwLkHoU2g
 TatyXeozKWdPEY2GNITJiQyz++XbwTgTlWjxU8ZfYeKBpZBZsFhbDx6JmKYkOes00Z6L
 MEXDIy1S7SHZdPP+Podi5maGPC+72ga3hMz0z1Vq0dfxMj5NWyJmsqhs1oPkKamg/cpb
 L6pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340421; x=1796945221;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1sjIcUdYbR3EMtqbomprnVzGHcxSXSxeDZ6CI+soyJo=;
 b=eNSXrNdIUnwfyg2LYZ5nHvt8RgIPvXu4eD4CwOk9zA/LWPiXa78+J7K+w63BVnsKUt
 TZlmHFVljsMhPhYmXYUAc5sBeI3SZa+XV27YqkwTZauTrn3EybW/6mVEjJISh76DgbX6
 VSYDm7X2IIXhZ6IOOGqntlAxqqKor/cJC8Ul4avxN5BaGY/6yQd0Ka8M2l/OUuq7T7l8
 zqWiovvX4gTFafvwbEAi1Ld0CBxYPxPZ6w8DErxh9EUN13mQqLrioccCGEv+tBLWLo+0
 sFUd4d9JGo56N5anGIBK5X76Mrh+MhdpP4jJtWrBJov2P8X6xYBr47nrVVYWQ2dnEoZC
 qZyw==
X-Gm-Message-State: APuU4Z8k35ZKl6At8T6vLn5N81okkPN6obtvJfQHSBCHtnU40vvgnPD3
 xWK6CFVMsUHRrheeyncSNe0WjWJrqXrdraSgNobRXJFsKGopldfMVaCoP60NbbHlYIg=
X-Gm-Gg: AZFdTZeib9POmgdCcqAwfAOM/vZ3BwNeyAnxLiOWF1apzYbDjd2Gioxa1IZIIZp6P5b
 Uy3x11Ho1gXP2fo8wYENp7WB4f/esp2SnWV7gsYDsvmPxLCcc8f3LHYzxp2lQoICFtqxkoYXQPw
 vaCdH4ffZiDS7UMv9hS9qU8UGxjyRWHhsP+T2+At1EM89nQrX5MY8hWLqXGIrzyt/6CVsTAOxrz
 /yHnp0xI4y70lhVoDrYYb4ionpxedd7RKHtFBfvt9o1ElYbyenNUi1V0BCyhd5I0LyePeJuU2Wd
 BcI+XCu/hkUIbCNnn2FF9NJw27HcKL4z7zm5PbbB50s/B80p2Kfe/VmML/OyB/myu6S0ZkttrO1
 ILD1zekoiDNQSO8V/2tiefLZ2TB7RTsAq5u5UXm9bWw33vRTy/JDtJXUeX9ubAMc93dXyTXqbDh
 5Vsf83kiBrwGJd5Yu7maYCAq74sLnhw9gDI0d0wKKgstuQVWIVT6kE8mG4QOVFmYRntRgaFHdAC
 mcTH/J3gJi2FCPAAwquCHr/Yj248c76ZTGFWXQy8P6McnYHn6opOiz5n9XAWhkfnmWCHcv2rDAJ
 GVC2RFPMHlt2sw0LyYQc/iIA/7EzkB4U9Q==
X-Received: by 2002:a05:6820:1692:b0:6de:66e3:a1e6 with SMTP id
 006d021491bc7-71bf1acf349mr212920eaf.11.1796340420875; 
 Thu, 03 Dec 2026 15:27:00 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.26.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:26:59 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:05 -0600
Subject: [PATCH v2 4/7] configs: mediatek: build the Genio 510 EVK
 devicetree for Genio 700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-4-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=CSjoybO76rT5Nah96AaRA9Ykh8Ogu3J7SaPlX8l27Nc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqmqOZureG9FYlFWxLBQDLa55nXP0a+w+vbH
 GTTykXPGGKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6phYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ABaoH/3YNRWXizNO3IcTmsvt5QBjPcndcfRT3dwsTywA
 KA/xfUofjCdc7nXUjsqI6b17Py5sVteUbgdHj2wCSTUyE17XZ/fUco9+9gM8QLE7kiS6982V1MX
 Op7ZxHsuf85hT9f4zslOIaFLv/ZwrMTYYYI9Jm+16DkpFmcm5vvfgkb+E8e0Gt+gtY0YwnmSSMN
 Tx7a+amwl6ORZrUz/TqM1b88Epv4Vair1C3B718s1oz4zFp+sS/f0sZ2xYpGDfT28/jCs57qMNf
 I/Lxj+NfKfetPQNC19pDL/Q9fOGnPsQIrbMTxDxnoSHkuoyiu0omLaYQ1aeNwm9N3gXayygp5D2
 KgJU=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Genio 510 EVK devicetree to CONFIG_OF_LIST in the Genio 700 EVK
defconfig, so that it is built along with the Genio 700 devicetree.

Both boards share mt8390-genio-common.dtsi and can use one U-Boot
configuration, with the board selected by DEVICE_TREE=. With
OF_UPSTREAM, only the devicetrees named in DEFAULT_DEVICE_TREE and
OF_LIST are built, so building with
DEVICE_TREE=mediatek/mt8370-genio-510-evk otherwise fails. Set it in
the board defconfig rather than in mt8188.config, so that the SoC
config stays usable for other MT8188 boards.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 configs/mt8390_genio_700_evk_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/mt8390_genio_700_evk_defconfig b/configs/mt8390_genio_700_evk_defconfig
index fe4f6ad9016..54996aaa3d0 100644
--- a/configs/mt8390_genio_700_evk_defconfig
+++ b/configs/mt8390_genio_700_evk_defconfig
@@ -1,3 +1,4 @@
 #include <configs/mt8188.config>
 
 CONFIG_DEFAULT_DEVICE_TREE="mediatek/mt8390-genio-700-evk"
+CONFIG_OF_LIST="mediatek/mt8390-genio-700-evk mediatek/mt8370-genio-510-evk"

-- 
2.53.0

