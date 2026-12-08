Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E98606A33B
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uaBPp8eU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfZNfy1s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10932606DB;
	Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kg_Tb8P4f7nV; Tue,  8 Dec 2026 15:34:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0329C6088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744091;
	b=FuYR3OsFl9ZoE8pGAv4pWcsFgxbY4v5MTkScuwFPnxLMbsLKDfDPu30xCw9/icfU7pqo
	 eZOuCkbZhl/QJkDo6wSWK6suEmsBpkV+TqI8TGQziQPIaFHiniee+Fo7mmL1EIw4xuDPi
	 WpvpVag4ExXfnAURDO06c+JKBvxvjQxoeS1Y6fziraWL+GHAkQ3dGoIYPdmsxWbY6i+Xo
	 5BzGTRekJk7tLqWzTmz4a2jgwGSRzXzA2gx+Oay0Kp3HNmX16K2QxqquTDX6v2RldRhEP
	 BW/PeYRZugCfvwLQg2l8wRHFRL/a4EUb+SoQEAb0i6ZoRdXjr+WqA/r9H1rhZld2XQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XFjlscHCiRw2MM0K4G+cfbynVrISEgJeGERfoKFNoQ4=;
	b=g0L+kl4zPHlOwy4uLtSUIUVkYFmTEpspW14sJcz4UsGA/i/WcqMmTXTRJkorVyDaHxWN
	 UrUFBc+m/tu5ZsppqTZ/UOWCeByqOQy7i/f9tjpMZXxuXEp1NRTPohUVmiIhyreyVG5qp
	 isbGNKxCOkVGJuighVe64UVb+X3WZU8wQN3Nf4ONwsRC4jWqnnA1SuSQJIDsAaoadyiqs
	 thsv++gJqGMabcRfU2Ygbr/0CrgkyQUepe0X4cVighBZBF/9qms8AP3y4MM5Ewc/w2qTD
	 QYh8Zwnc/mvYpX0BJL19uVOuL9LxNlIoBaqABQBLq+VpZsN79ubAnt8Ru1q8MgE6W5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfZNfy1s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744091;
	bh=XFjlscHCiRw2MM0K4G+cfbynVrISEgJeGERfoKFNoQ4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uaBPp8eU0jSzIa88nXbqx1dsmG3cJl/tyhuihTu8fO5ZKIdX7HOvfJsLh1xoHN0zT
	 r0aYtZwZbHCA1fxPUSVbOI2HekR/DQfVcIy9NEeKyflwnFK5EsWGnSMwurvlmQamOf
	 atDcX+YTV6DUDOK/CkJSrjhhgYISiWflCV+r+heAyzgcwYdNBWdZdKPD38/0cm2kCL
	 xNc+OqUsAa0WazILEdZ9y3xgCG5OcqlWsscFpLg+sSTpomp9jDJu2nKmfSf0dfjRB3
	 v4s22iqONip81+s5yxxkfUOpkF9eQs0J7HAkpPmhxkMg0PS2lE2+8inT+3DH5tIy40
	 JuaNsmOtTMeoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0329C6088B;
	Tue,  8 Dec 2026 15:34:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 929CF325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 840D8606D9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DjEXdLPvUxOb for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05AE56069B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=hfZNfy1s
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05AE56069B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:45 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso39679535e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744084; x=1797348884;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XFjlscHCiRw2MM0K4G+cfbynVrISEgJeGERfoKFNoQ4=;
 b=hfZNfy1sbtMZbYtXTRLPiImj2r6n0uNfgvdVL9cF8zsMWNewGxIhyelbM52PNIf02w
 WaKiWZms3C5Tf8uPHjbnXmdmHJuVGjumvakYWLbcWKlSpHDUb+KDA+eBy+4Sc37wJ72M
 H0TkFp04qeQ2COH9nlQV+DsOBG2uhjjPVCsxhBrztGulaNMrJTITSevtgFn1JG1i9+jG
 2HiphnhmQRJA3RqsGkJzMf7ueAc1T81YHon3HRlhDqzJqo21O0pd1XRxdKSNjNetaGVt
 BEiEu6/gEmcMMZYRxO12NpWDiaUOhIFOAvfIH3fmjZIjYFQkTPqceSnDnpKRO0cE0Aa6
 U0VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744084; x=1797348884;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XFjlscHCiRw2MM0K4G+cfbynVrISEgJeGERfoKFNoQ4=;
 b=je0/oRzFHT27YrKqEsve/jJJZVuTay4iooI5IxhrSIHopIPjWx+7wJFh7Xxjqvb9DR
 g5Z8S92rJwrOuPgoqCMQvLJCc2zhObFFsAwNvv0RyvYBbCMdlkK0Vw+9L4PD0LoCHLIr
 zIdrQZAVNbctT/HWzs10K+rLvGHI3VEGHMud6s2YcLHhQ2o9CJg1kBtb03Frgpkp4Ffq
 PIRXdBBTKzyUzfqggWn3ajAK752V3xwsGvmjwd5AJ2PmniWZ0DZKfoeLxZULyK6HPpao
 PLhHSOvOVa1t2Lem2OpetSpVpPBR4sWfT2NvXkPX/uGCZUuMyHCyy1CBDsf577bH/TTQ
 46aA==
X-Gm-Message-State: APuU4Z+MV7NKOsjPJmVl/B0jeUPN23AixbQlBpDxmDetp9/xF6KLl/+F
 p/sFVYprkhx87sTrmCQVh9uxtNTrAmPNCzXWKXlnd30RqU+D33frAk8imYyjHc4mj7I=
X-Gm-Gg: AZFdTZeVqPPtQPN95V6R5VqBBFqHOMg19bSkibCC+tTjV7s+XLnZnkC/n5GEDtz6zaO
 tUiwQeXYjVsfRFuw9zhtqRruOzySvqoAqJA1wtCKeUOlrGr7qd+bwbjsVmfJbxN8sfdhOitR1mA
 qO2nbSH04Og2S5zOYDZq5QcYRkUXswljrm+niIoJFpkDaqHbkN/ucreXjKD9Aa50Hvbzb5NXYZ4
 lp5UB428IEYjdWywPzs8Suj0u7T08u6HqgJGUnilXE3XzLQl648UAhuyzPCGuZ3pmzWHz4fap4L
 mI1vISj/vqU3+3fFXVMB32Ozv7uxbRaCiIjgQ/Py9DPV/vVVe0y2tN061GzDcyIC0dbRSfTzR4R
 eiouiN+Jwls5djHaF+xZ++thY1h7X81ch2ZTZzYkeABOGcbm782x5SWCe6kaPKMxsH+ig2siTk8
 Rod4cGRgqVNqhvtZrdjWYDIr0wKgkFnLMxfMhyTqhCKi0JV0ZZ+fkhPzK27BVmay3OgGXWSThIM
 GAoZEsWVL1M8wEZDGN6nGSsW1G1srnPKmVItJ3mR1/wyVdlkbOpm8mb2TbX1efCaSiutDqTG8g8
 kCjk9MFQBPsy/BWCPxEdO+VOSH79maqBMg9K+4IMpriVT7tlQPQD43vACTCH0DMerlpalG+C
X-Received: by 2002:a05:600c:b99:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bbeb8c93e4mr303687195e9.14.1796744084249; 
 Tue, 08 Dec 2026 07:34:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/6] Add UFS support for the SpacemiT K3 Pico-ITX
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407998.208986.11726831534479967493.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=1876;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=s67xoFcMf4pfkSjdJ6SlMSRJp9m07kYmDfe31PQ6ra4=;
 b=IjLcdOYN3aSyOaxqrPRCHK35fSZwDTEjYMH1xRnRXSIGw2neb/afWraRS9q7ToZ4259xS3Ksl
 u37AFq0SsydDgZIOFBwZ0iqaTL8HWBzMILqD9NhGQfOooPDB1igSnEk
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

Hi Julien,

> This series adds support for the UFS host controller of the SpacemiT K3
> SoC and enables it on the Pico-ITX board.
> 
> The driver is a port of the Linux driver from Yixun Lan, currently under
> review ("Add UFS Host driver support for SpacemiT K3", v10 [1]). As U-Boot
> has no hook around the power mode change, which the K3 needs to tune its
> M-PHY, a pwr_change_notify() op is added to the UFS core.
> The UFS reference clock, missing from the K3 clock driver, is added too.
> 
> The DT node is not in upstream k3.dtsi yet (the DT patch was split out
> of the Linux series [2]), so it is carried in a U-Boot specific dtsi
> until it lands in dts/upstream.
> 
> Tested on a k3-pico-itx:
> 
> => version
> U-Boot 2027.01-rc3-gf3441d4034b7 (Dec 04 2026 - 16:22:57 +0100)
> 
> riscv64-linux-gnu-gcc (GCC) 16.2.1 20260810
> GNU ld (GNU Binutils) 2.47
> => fdt addr $fdtcontroladdr; fdt print / model compatible
> Working FDT set to 4fef1aa20
> model = "SpacemiT K3 Pico-ITX"
> => ufs init
> ufshcd-spacemit ufshc@c0e00000: [RX, TX]: gear=[3, 3], lane[2, 2], pwr[FAST MODE, FAST MODE], rate = 2
> => scsi scan
> scanning bus for devices...
>   Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
>             Type: Hard Disk
>             Capacity: 122136.0 MB = 119.2 GB (31266816 x 4096)
> => scsi info
> Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
>             Type: Hard Disk
>             Capacity: 122136.0 MB = 119.2 GB (31266816 x 4096)
> => part list scsi 0

Tested on another Pico-ITX (same KINGSTON TY7B-128) with the vendor
FSBL loading OpenSBI and this U-Boot from NOR. scsi scan / part list 
see the Yocto GPT, ls on the ext4 bootfs partition and a 128 MiB 
scsi read work.

Tested-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
