Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D521606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P4O0Kv9U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crx7jZBN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 592AA41151;
	Thu, 17 Dec 2026 13:33:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IGpQ0ozVp5Y5; Thu, 17 Dec 2026 13:33:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A1794111D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514382;
	b=PlP/DnDL9d1rVA3obQcldvLohhIKDlji+EGwg2+fGQuVfcw3IjlX85DJSXsc7TeOouNx
	 TSn/W/UIEOSwleAlAPAKmb2zW/j6CGbLXbbXXcSxsVC6iht9JkgX5ggAx+8hGrwaI83EY
	 W6MZfOq8BGEZZoY1aQeG4q01TeKo3fOslK7lTXBBVXP3f83Cnpj1BBdtQii3WmyttN2Pf
	 ZZ3AybIrnRTsS33uXqBXspsIwmBJyVf8TRtR/dh74zfNRamRmTxp73+Qk4oWMqrieXnma
	 QIUqSZfMR+2Beg2yGAbFVwKI3glneeHwRuByCBRcVn2WZeHyAxEUvxyEGkpGoFppLyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514382;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TMusJ1FNKv6bs7iFwwojH0gGGEHWI0TaLWVvWnhZaVs=;
	b=HFwKFiZA3eDLtVGYS1b6dDXheKpY2jOPdAn7OEunOmjsK7aiT49Zw0cSu4ujlMDbum13
	 NDrTZjIoX5aWxE7DCnGUyv7wHyRb7NK7CUoC3JMgV0AxHgCxLGfllt9umzitI/O7oNEyw
	 HB7cAG7jUGWRreYE3iZEuTOhD1NCozy7ORyXuabkxwGYi51wHnePfXWUmH38i+cere+RK
	 SJ2VNG4L03J2xHNp6ngJf3MSsDviDj3lG72slADJxTNC3qO4LeD0+j5YeCRWd+E3rr5sj
	 WfBqTnpIcncOrxAOmw1qRKqsYgzT0+hYYQV8rcT7LMLgLNXRLD9rxx3Z2K5kBV+RYcw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crx7jZBN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514382;
	bh=TMusJ1FNKv6bs7iFwwojH0gGGEHWI0TaLWVvWnhZaVs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P4O0Kv9UMBW6icovg5mpas0Z/Byw+yQRuNrJn0dU2qJ5B1GeLzdXtY5arNZeYU2Rt
	 p0R3t5wXYcTsJ0iNObqwNntIjmELtOqQb/BB6Eag9FJQifqGYLBsnX24VrAjN1ny7r
	 6E+aSuDnWr9XX6gQEZvQjmM9CvskEBdvRnWacQOI8WmSIeWxVfsM95466K1UbB4/CL
	 5xf9NR8EDY8Ir78FR/4bEyByLPSr8OS0yvOTTeWfqYoIjCVlAuyagE5t7Ptm5HWEur
	 hum2nUVTH2+xi5fdM8bkIkSgtLJBCLnBwLP/0YR1/8u2tr88Vqus5qdYjAaKmbiiPu
	 caGQTaO9hXI7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A1794111D;
	Thu, 17 Dec 2026 13:33:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CBF541A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:46:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C7CE340EB4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:46:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XHdlBbWRiIo7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C95EA40E93
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=crx7jZBN
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C95EA40E93
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:46:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E177345655;
 Thu, 17 Dec 2026 08:45:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7446B1F00936;
 Thu, 17 Dec 2026 08:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497159;
 bh=TMusJ1FNKv6bs7iFwwojH0gGGEHWI0TaLWVvWnhZaVs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=crx7jZBNThN9jeL3FL7784LU19i/aveKk/bKo1dcIwenHppT90wOdmzA5IldDYGxo
 1iJ6k23YRwh6Pdnep2d/rG4hW64Ee/h9oplrhc0MdthwBwIDehBayWf0GBvq+1DzLd
 nR9ogk+rAuJYvLDEMG6EGeKiONGvEkqqZoQkx+PIXh0K9CKLXxQ8WOVCEIq1TNDw7C
 KJGJaMZKcZTLSJNPD4Ui9HETHQJJYyB/LZf9PQqGygGD8hURaIEEiwdsiMJkhMnKDL
 W8tXMJD1/dJ5VFdiR4YR8NkwXDywyrswAhSLLcKkN0ZzKldRewczSA7UZ/bkGLCmKI
 yo9/nKSJfpRXw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH u-boot 8/8] arm: dts: qcom: akatsuki: re-enable the UFS
 controller node
From: Sumit Garg <sumit.garg@kernel.org>
To: Petr Hodina <petr.hodina@protonmail.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Angelo Gioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 David Heidelberg <david@ixit.cz>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Jared McArthur <j-mcarthur@ti.com>, 
 Michal Simek <michal.simek@amd.com>, Udit Kumar <u-kumar1@ti.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Tuyen Dang <tuyen.dang.xa@renesas.com>, Alexey Charkov <alchark@gmail.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Bin Meng <bmeng.cn@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Kory Maincent <kory.maincent@bootlin.com>, Peng Fan <peng.fan@nxp.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Janne Grunau <j@jannau.net>, 
 Julien Masson <jmasson@baylibre.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Philip Molloy <philip.molloy@analog.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, Petr Pavlata <petr@acrux.cz>
In-Reply-To: <20261004-b4-ufs-sony-v1-8-54e71c95ba62@protonmail.com>
References: <20261004-b4-ufs-sony-v1-0-54e71c95ba62@protonmail.com>
 <20261004-b4-ufs-sony-v1-8-54e71c95ba62@protonmail.com>
Date: Thu, 17 Dec 2026 14:15:42 +0530
Message-Id: <179749714206.26825.6200212668240400875.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1515;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=kUBfDKxFpwuxK8hxyUpLtqOfzpED7ys9Qnb5I89iGy4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF1ox1N4P5rVo2xaUXy1/2OLverZbfxq37RVmtpM9/
 HPprJ0SHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJrAhXJwCMJFrMxj+ZzDzc63Xl0kRWLxt
 49LZcY1zvi8/cVJtmlD1y5SJ6vxFTxkZNjA+mPh2ar1enOvWfyWZF9XzNY8u8DzvZWdycE7qlBQ
 eRgA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Upstream Linux explicitly disables ufs_mem_hc/ufs_mem_phy for all Tama
> devices (sdm845-sony-xperia-tama.dtsi):
> 
>     /* BIG WARNING! DO NOT TOUCH UFS, YOUR DEVICE WILL DIE! */
>     &ufs_mem_hc { status = "disabled"; };
>     &ufs_mem_phy { status = "disabled"; };
> 
> PURGE/UNMAP command issued to these devices' UFS erases the bootloader
> and permanently bricks the device.
> 
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 45e9076de67..9d6aa8126b7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -687,6 +687,7 @@ R:	Sumit Garg <sumit.garg@kernel.org>
>  L:	u-boot-qcom@groups.io
>  S:	Maintained
>  T:	git https://source.denx.de/u-boot/custodians/u-boot-snapdragon.git
> +F:	arch/arm/dts/sdm845-sony-xperia-tama-akatsuki-u-boot.dtsi
>  F:	configs/qcm6490_defconfig
>  F:	configs/qcs9100_defconfig
>  F:	drivers/*/*/pm8???-*
> diff --git a/arch/arm/dts/sdm845-sony-xperia-tama-akatsuki-u-boot.dtsi b/arch/arm/dts/sdm845-sony-xperia-tama-akatsuki-u-boot.dtsi
> new file mode 100644
> index 00000000000..a6e7ba45e92
> --- /dev/null
> +++ b/arch/arm/dts/sdm845-sony-xperia-tama-akatsuki-u-boot.dtsi
> @@ -0,0 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +&ufs_mem_hc {

Since Shujath has already posted the patch enabling the UFS controller and PHY for Tama
upstream, along with the reset GPIO and supplies, let's rather get that merged.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
