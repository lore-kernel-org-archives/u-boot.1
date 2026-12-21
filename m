Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED737606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dR3UGn/1;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zKGDVRek
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC459405B9;
	Mon, 21 Dec 2026 14:46:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3IFb6AK_LQON; Mon, 21 Dec 2026 14:46:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B82C2405A6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864398;
	b=jCbtUmMJPEhFAaj1TompFDMDE5e29/5SKIm7PGxdPyrrlI292u2lhFY2zocGE7+tEGkE
	 owKi1L24uq9d0Tr18Z/yQMnTd4xnm7v34yehN/yQH5gF/Jo/HHMc4TJueqZFDXbSfDgIw
	 aqRi9gHu7ZtGMYG1RDdUHsZDUoGoTKi3Goxd2MeZg6CkR/zrhFzRtXKFvsUAI6twVfM1y
	 IuFcKZzDqFeK7GPxnBGusyHxCos57sjLW+mYxF1TdTBLthkUvv8qWTsjYP5WK4RgnhFqj
	 U6mauWq63Vmk5rvM+xnTs4m9g4cuvjZAr5N0f2tb4jXiExt+aL9JDCyaCwcHNrxl1mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qWZ7wuEASBm7DbRtlbLWqUDOp1ikg8fCDnaR4k9XVOY=;
	b=p9bGKM+pxqPN9mTkciIoeYPr9LRigtYpWTvXT3l1aANbjWSXq7WCsxkSZiV/fr8jIlCl
	 trLelBUcXuBZHWMQrVF+S70C1A5Mn9e4P0my9Yzxh6QBL7t5i8VKEJ0AzLilKQV2hoN2Y
	 aybK34r0S3CfTfwWdVT9R1MeO+LaAgnd/oS8epJZ1jVzKz1VQMAu603ssmEOqkKajWATY
	 fClSOFjUaGsg5XA8RjBfCZoMfR5IUlaLYYKxz1E3CZnJTWHARoVdhIbr5WE6Psn1A9OMd
	 ZdNfombmKy++2Ef3d9c/1/Kap8HQVgDeTfl0klSMJDAab6VtrRqiWSxvbXbXo1pWOHg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864398;
	bh=qWZ7wuEASBm7DbRtlbLWqUDOp1ikg8fCDnaR4k9XVOY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dR3UGn/1krTRc/tA0paJ3qAAHXvGv4mmuXoAd68vz7M4JcvCxkkwMy2XNmhFRIQuf
	 HxRsMzfA1V2SzsTm1s+O9Yn8D7Ijm7Aw9BjC1PdCDANtNaixg8hMOhl6lWizZv7PuD
	 oE6RbvNe+AD10Qr3fjESSESmPcqhG4b12gQ4fGmpMDzM8VOBDxYCg59iY/tD+LE+jn
	 cOyeC/yzVC1JrSEzus8N/Hno0xlKLH81izFbo7a1Ebf6LGjI9nc+dtixrj4CfXrho0
	 gghVJHVtUE94p3B+QeS2n8YkkaUjN52gVdvY5fDgyFDju4ojj/EfzDX88OY12/ajwg
	 P+l6YO2OtoHjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B82C2405A6;
	Mon, 21 Dec 2026 14:46:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B0F2105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 40C748084A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id almCgUiApXlg for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 412A480CCA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=zKGDVRek
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 412A480CCA
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:32 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so32390085e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864391; x=1798469191;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qWZ7wuEASBm7DbRtlbLWqUDOp1ikg8fCDnaR4k9XVOY=;
 b=zKGDVRekYK99RyMd/pk7DsfKzIpwL8Tt9Za3JnkuUFgWBqbSCHLF5yxB2g9Fp+iJ0l
 XBFys+GKfBaQ5itvZ6fFKsuqP/MvcHa3L1bBk7BUaHo3+2FF0/baxQemmrrvisS5xrsT
 qygDip1491MnOUoTbIdq2NUWSQRHJaGxl/P25WJ9svmsf3lTIJxLnYT8v44/Vgn2zCox
 Fdd7s5sbE6USLBxLjNlEKiAjmwJnK4Knznmp3ed+2RLEPcT1lhqqyArWvsKJhfMwNKfm
 vDKlezzx/estxjkvV7g7JasFibBuH2xrRxvT6Yppds3+ILi4guw2+wJX41WqfHA0v3c+
 Scgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864391; x=1798469191;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qWZ7wuEASBm7DbRtlbLWqUDOp1ikg8fCDnaR4k9XVOY=;
 b=sj31YBA3hL9A4I9WzO224qX9Tfv40vCv8j45VEljM4x+xiONSvYmwCucSAnH+QfYT0
 lxaNKzkZ4xqFaZWZDrP68AuBVf2iGlRP5npwouh2pkOhvmTS5ywNIrkcGRYmF3bvpegI
 VM3KukemGwHPl5B51E+yjiNcr/kcuNl2qiy8MzKj3sy4MLfCPd0x0FpPQl2dJM3c/fv8
 W/W9/KOnes7OpZ0BcxGjPVJ5nF3TV06FCnwvYrUNWvKb/BhE307wdYpJS8GV8yxmVbPs
 /voNGK6Jxhi7ymmfgUWr+asz4hb19CoznLZDt+QiD+dN4MV+nI/9AySNoF8omuEJoiuo
 uFrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJx6oHatL4ZBllSAVrYxa8EN+QJdeUoBzpiwxprTkvyvYaUsectAx9lfKQ36kPaVTCUiui0Cs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF1BdRsGwAAfwDtcS0FF+OsoM3I7zLBIeA1ZprE8+xc5yCG0wrI
 gu7pegvlw9smGBj2exguFq5EI4DHtVT/ujDUsekZy2RH+pF3oR1s5GpTs5J+R94mv+g=
X-Gm-Gg: AZFdTZe+7L5iH7cv7I/iege0zzfFJMj6U3M5WQi8tnBQvJpv4rHq1jmTyiIqkTx6n82
 pKD5jbLIuz/phn2SJxGGc0uXXDSWwbtDbgzCVk0qvh44fTUdWPPrxy7T9vgijJmlgz+RGDYYDGg
 lQgzgWeongUJydmemMGUFP8ChBCTcgr/meAs3MlGO+TV8KGqijvJ2ECG8OrspkWvdnWBcizoSjg
 oIw2VLsNzqSh6Wg2I0FJZEUoHK3Vn5M9nbkZsBEfEUi6YvxpQXo2RJeDw2zINimw+bikANs1qpf
 n1rb5AtKIpn91hMJOGSWLp/YdRiGvzo+c62pBURMsZ8BHuObcuRFWASFx1xy4r5xE/T5ld1a2s6
 cue1HUZFVkGrVFltcukXJMsnwXjQQbYBTdJakQ1K3zAanMttLnJ0+KaficOZwEp1x5+y0+mnjq/
 VWp2dune0PXKOok3yl/cMSbDmdZSMfs10a2aK5bjHtliggeZYKB2CABz0YTGpyl8IHZd/hU7Aqx
 grh/hQdBERwqJ+u47Zti9Sn95IfFkiHvNrY3k/dl/upReLx1toYPD6jbfPVS4Om3RdKv40moYbi
 A18014os+h0y/K51cqk7czVHzGK+8ooX8D4v2+2MpYFhOgT4cqtTy38uri5Um/LGf1Oc13cDcsZ
 ubz36cesltsyrKPR4
X-Received: by 2002:a05:600d:82e8:b0:4bc:9068:fc4f with SMTP id
 5b1f17b1804b1-4bdb2552e1emr120288285e9.17.1797864390850; 
 Mon, 21 Dec 2026 06:46:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm259967035e9.2.2026.12.21.06.46.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:46:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Igor Velkov <iav@iav.lv>
Cc: u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
References: <20261013-b4-hc4-sd-power-cycle-v1-1-cde760a256a5@iav.lv>
Subject: Re: [PATCH] arm: dts: meson-sm1-odroid-hc4: power-cycle the SD
 card at init
Message-Id: <179786439027.2264396.8513717723761069969.b4-ty@b4>
Date: Mon, 21 Dec 2026 15:46:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, 13 Oct 2026 20:53:34 +0300, Igor Velkov wrote:
> mmc_get_op_cond() power-cycles the card, but both SD supplies,
> TFLASH_VDD and TF_IO, are regulator-always-on in the Linux device tree,
> so regulator_set_enable_if_allowed() leaves them on. After a watchdog
> reset a UHS card is still at 1.8 V signalling and U-Boot fails with
> "No partition table - mmc 0".
> 
> Drop regulator-always-on from both supplies for U-Boot, and keep
> TFLASH_VDD off for 100 ms before it is turned back on. Linux has to
> keep regulator-always-on: the boot ROM does not turn the supply back on,
> see Linux commit dc7f2cb218b5 ("arm64: dts: amlogic: odroid-n2: keep SD
> card regulator always on") for the same supply on ODROID-N2. TF_IO
> keeps regulator-boot-on: after a reset a pull-up on the board enables
> it at 3.3 V before U-Boot runs.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic (u-boot-amlogic-next)

[1/1] arm: dts: meson-sm1-odroid-hc4: power-cycle the SD card at init
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic/-/commit/74a9c57368ea6a2f02bf9860960ab2f217a3d986

-- 
Neil

