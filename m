Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F76606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 23:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sfhRxGDY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iYrrWZ8f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 377916066B;
	Mon,  7 Dec 2026 23:18:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mWvkxI9MueNj; Mon,  7 Dec 2026 23:18:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A28D60726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796685509;
	b=pIoW/nJIx1jqj8VfPDGZ59ajrHB/QT6V7s6EIihVx8YnoJTYpd3GyzdhdsGNA4Ulb2xf
	 BQWR4xMaO6+4X8A+6yV1VH+Lre3SutcUxykmf3Ey39iX/lrymXJsuw9ygp0fmFHrsxILV
	 XutmOEoBt6cdPLic2T5XHTHzHb+aEEcCJVft+nztP/2IXV4kga0waoNYHDUfWzhsMBOl4
	 9zi/m8T9BdQpxBRtmV3YR96Ry3x8BMVAbXAsqbW5t/msBlgtXc5yZbTrX2W4v3AMTw3Cj
	 ksdiguPd/4PvzozzLu2Bhpu0gL/aJN+bM2aTvIqngIreZqTfMhj1/k06DJNHogPMxaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796685509;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FMtX8rhXcevZPo556kDC9Q/vkOBiJC6klAxdzzmuKMc=;
	b=P5LtUvRcTn/QyM6o/CzZSToj1yU9P+sonIz0yT5Hm4X8OolWMh1Jd9Evzvzl/waG8BaQ
	 QWTHx//tmZ2Y62Z0iqvxBj+7UPVrpPl1jrKmjU8gWrrEYNrS4PhTxF3Y7jS6BwRWD2hzn
	 3Hdqxt6xZwJ7ZGEyGZneB8+tygvQhbCebk/9yyW1WUbKsLDJK5Zn43cXtc/2av9L5hDBl
	 F+g2KyE0OoE74ONrkwexhq5vWEnhw844j2Gv9YH5J2aGj0Vw7MdpdLiGzJ+0yGifGGBdc
	 Bs9Ztfofm9AFx56VQ2XcdjKji3r7EOfMIKKIaHJrOUdmH2M8Y8+lHPEaHVCWX+ez94g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796685509;
	bh=FMtX8rhXcevZPo556kDC9Q/vkOBiJC6klAxdzzmuKMc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sfhRxGDY6hQRvv13aRWoWrDH+/Psi2m5FZ9+5cf4yTQqOZNKRhYA5afaC2Urc8/1u
	 1wQL+iGIB0V909BWHoI0lUaeihNqFWKYcjkIBKae3OFierKamrqwIgk7zvaNgMT6dX
	 /YgefpHILuRBCfHlwuVN0n/qBytNyUoPgM0TNNPN14n7Ih5bbyUFqAHkOdIIv0p376
	 ttW1cXzQhSev7OtqiSJKlp3Afkj/ERbVkPICIhnEl7EQD1X4BVwEbgnD8IB12APQI3
	 Tkvx98jAhhJQq6My/0070wiYJ6zqbEEatoNfYuK7FBjsI8hIdg4U71gAQO/6STNBid
	 dVm0hj0jnY9Xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A28D60726;
	Mon,  7 Dec 2026 23:18:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15480109A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:18:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF67C401A3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id opPkigtN7kc0 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 23:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DD534019E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iYrrWZ8f
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DD534019E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:18:26 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8629ef48703so2135960a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 15:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796685505; x=1797290305;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FMtX8rhXcevZPo556kDC9Q/vkOBiJC6klAxdzzmuKMc=;
 b=iYrrWZ8fiBBY38/rJVc9kEyJ79RGZasT0q5NXeifvAuMzevVkJ4ckyrm0TIbTRhbCY
 Ocay2q6ZBCTlNQ4SLlBJ8MQt5uzX0YVDMeINvXy2P49s9Yd0Tf2Y9KeYOA4lMuBDMlrF
 LV1rpbcuOrbyffrwVmC+kfjLaQQ5171VeLOn6lWUjQWmXUvZYn1daohEABdQ69+hOprK
 7aiALvJRrpmDmoCQ/6W6ZMRA4KlzNQ3OszjP8R/uZSaKyrOflJdeDf24O9mT0Vz5Oe0J
 v23E8JxMaPcyHtETkX5Bjn/HagFXqze30wTCXMSAsyU/4vsOtI2cFLYAZxQlkcaZg1OR
 SKVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796685505; x=1797290305;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FMtX8rhXcevZPo556kDC9Q/vkOBiJC6klAxdzzmuKMc=;
 b=ALjrSMjouT+tZ5gRBBql6vUFE2LJGvWNshBZK9eub6Rcov+15pio9CsZtkY94Cf/X2
 9UubRvuMrc9hidweRowtJ+9JCHIXYtPc3lSCbgBjAVdmeWO4zZngJ0IFDihoURQLXm0u
 +j5xWsmx06s4LfzWRcBhyfygKHnUFpMhslI5e5pea3CFoSr8U0V825jvDxE6k5iiWLu8
 lE/vc7jrtrfw/T7JGDZ2BMUHr7FOhLLAAVMHlgG4uFOwprnzKE6LTBaFJBka884BN+vP
 hIc/9yki5LmnmP/acMr2xJUFsJ8Rg6oSr/ip2fL9OjrTqurJ1tIqY9Lwk33TRSZF/Dgt
 ixjw==
X-Gm-Message-State: APuU4Z+q3cjFb4bjXmCzsmHTNYBe96dBKCrj8Fwn+ozlpvjkIPl2eKN1
 AZXzH0Hz6OLLmbWh7ryMxbGpR907F8mqVZ9jYJ2hrMlyy7KimdeuXRW/br3Hzb3ynnw=
X-Gm-Gg: AZFdTZctmcNZQBMNSJxSFD0m7yRl+sAov4wsJ3lHuFXXJGpvQIpiENpgBQctH4W/Rbq
 kJnAFgSvqz3DDqr54Pldv6EqpmddIfik+zGr8BG2JoBeETtXrLOu5WRU2jk14Qm5Gl4pl+YJK/m
 FRF8prF37zLBcqNLj31mrphy+adE1RTikyT8L049Kttd1hunmh3pfO7jjZWBG+5HfySLo1w3sFf
 wNl9Zkn19FLLz1tUFk9guSIRV02egslUXYnGMqdn1SlH55qJvW6IYRUwohp4eDjrSZ2zr4rX5bw
 3EXjYA1Y34eMhh9fzQCtrLWeq/MHWDSI7oarASudKKwX8u/a10YS0s1pTEp+cMEDHcqqnZdoyyO
 hw2A20fuff0CLMx/OkD4tdndsgR4J2bm1ofWGIs0b6QB9ecZT3Tkz+LbscovXiVM4ABVSFQyO0H
 obFSPwABPV9SGy3d+PB6dpQ4nMbswqCT4sMCl0l2q3LZE6c9AT2140tps6N9nDAlG3g3YAj4ryC
 ZprMVBRFZCoLlzP31ZRVAKJbLxtQnoinuypZvNKFypvQdZBlsIfZP4bzw2DMvlNKMIIQg+2PQwD
 3f643Xm0D8iYe4fDglSN5EWxrrMltYG1Ug==
X-Received: by 2002:a05:6820:221a:b0:71b:b200:2695 with SMTP id
 006d021491bc7-71bf20700fdmr9729446eaf.18.1796685505545; 
 Mon, 07 Dec 2026 15:18:25 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef128e7fsm10643383eaf.9.2026.12.07.15.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:18:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] tools: mtk_image: fix image generation on big-endian hosts
From: David Lechner <dlechner@baylibre.com>
To: Piotr Kubaj <pkubaj@FreeBSD.org>
Cc: u-boot@lists.u-boot-project.org, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
In-Reply-To: <20261202104912.28308-1-pkubaj@FreeBSD.org>
References: <20261202104912.28308-1-pkubaj@FreeBSD.org>
Date: Mon, 07 Dec 2026 17:18:11 -0600
Message-Id: <179668549162.2113561.18206573374572393833.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1769; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=uOqufYsgQzfoWNVytdpjyvzsX0RS7tRlkpDGAW9baTI=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFz65HjyJblaqZjJyGWLNJ9uoJggoDgboEzsKj
 EGsXZaB6bWJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxc+uRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AtUoIAIZrxmJODL+S/QXCzheAhAZY5POR2/+9yJ05lGa
 0tca/UgqL4Uz7jir93OufZiLAgqe2frq4c8g1AT38Zd3nT8InzpXNWtmiUJ+8rOL3uueS6Z9WyE
 RQNcDxrd3z2eVrPh8nSmsH9nrI5jAvwZCOlm0qQWetFEbZslvL7TKPj+ZA/YVDEy6pthQz+jGhd
 /kW2DFqOg7J2bjFSqX6LNmNC6yu/t9f0tMu9itWfBxVse+lFwNzMEnB2ehUZwuz1/XhZJkw8ROQ
 214XAz8PRx8ZXQ5NJBZTly0ckTkuDpsl7St2HHTOrbezEdnuAlHo4Raf5W1xUnalM0wgQ56yAkp
 jFiI=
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The MediaTek BootROM headers are little-endian, but a few fields are
> handled in host byte order. This goes unnoticed on little-endian hosts,
> where the conversion macros expand to nothing:
> 
> - mtk_image_verify_gfh() passes the single-byte flash_type through
>   le32_to_cpu(), so on a big-endian host the comparison never matches.
>   As mkimage verifies the image it has just written, creating any image
>   with a GFH header fails:
> 
>     $ mkimage -T mtk_image -a 0x201000 -e 0x201000 \
>         -n "media=emmc;arm64=1" -d bl2.bin bl2.img
>     mkimage: Failed to verify header of bl2.img
> 
> - put_ghf_header() stores hdr_size, sig_size and jump_offset of the
>   GFH_FILE_INFO header without cpu_to_le32().
> 
> - mtk_nand_header_hsm_info() and mtk_nand_header_spim_info() read the
>   32-bit page_size and spare_size with le16_to_cpu(). On a big-endian
>   host the result is 0, so the GFH header is looked up at the wrong
>   offset.
> 
> - mtk_nand_header_put_spim() stores the CRC16 of the SPIM header in
>   host byte order.
> 
> Drop the conversion of flash_type and convert the other fields with the
> macros matching their size.
> 
> With this change the images generated on powerpc64 for every media and
> NAND header type are identical to the ones generated on x86_64, and
> mkimage -l recognizes them. Nothing changes on little-endian hosts.
> 
> Signed-off-by: Piotr Kubaj <pkubaj@FreeBSD.org>
> ---

Looks fine to me. Since this is a fix, I will add tags when applying the patch.

Fixes: 3b975a147c3c ("tools: MediaTek: add MTK boot header generation to mkimage")
Fixes: 3e3332130f4e ("tools: mtk_image: add support for nand headers used by newer chips")

-- 
David Lechner <dlechner@baylibre.com>
