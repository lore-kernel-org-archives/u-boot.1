Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5946606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=srmq6ovx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I78UgjD1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0459406E3;
	Mon,  7 Dec 2026 16:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaJ1V0obezwS; Mon,  7 Dec 2026 16:18:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7880406BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660315;
	b=PymbqJ4NaqgFjG7O4kRgnPW+SmNntt0/PJQIW39n+238UhakA52aSiB1ozCx9e8hd/jY
	 Je01UTyY4CmuJP365jr6CgCFwfbdH9dDr/XsNKkS042luzuHT4LpqL1aGrmiH1w/vE58+
	 1OdjwlhFonXZSSn6ZGxURZw+uiIjZ9N+yj4qyVboH0255sVWwdK3DDbYUzzfE0UpVggAW
	 deW0qvzhHTAomsoXAwZU1pgdKPTQ1Y55bm669h7e4iqH54HLETz6CK84tAucVYMCammGF
	 leLPNoxdOMceSyKIC+TQyGxk/xyV2Zn3uBwB8pgBrrXYnOHD0VvKyU7tcIOT3xVaebg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yVXQCmkXpgyhui3LD2XgzHrBoElFJLH/jvFnJYXPFA4=;
	b=PRzGgVHtMOENKqg796c0aZ6FBB+zvyot+RT69xbstGxRNsbeLTcwgdC8zBd5p5L9r+dM
	 GDyfzxsqYWra++AxbYnMpcQcKjlHjLQ9SWV4FBQtjo0nbY/QINGRsN4mziFFItKdCZfqV
	 PjQTKgf7cPG00e5MEUXcRpnrXFQtVnUjuc2ahKaH5fVAZu7EUdXtswEPNEtgXjWPER+Rx
	 UTDbM71/trR/iRZo6DHaFAt76JnBaE+m1reZVCUDxs3AOjFXenY1ADSvxyy+EicU9JF+L
	 fxYhUMhTKJtLwU2UjfmUc3FMM52fP+iIBML7WqA8k7fFKW+CbjvWuQnL5qyoIYvYs5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I78UgjD1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660315;
	bh=yVXQCmkXpgyhui3LD2XgzHrBoElFJLH/jvFnJYXPFA4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=srmq6ovxtjZDL1/gfCevewkPrxtT0jD+w6H5YTYYLaYmGE3Str5mmOYCKectTAt7b
	 g3Zby7zLflSUtIIqyXQK7wNSJEAYZPEL346hSR9lOmk3CxEHi/MhrmGx1pWxEj6IiR
	 zxUUEY1R0My7EB4CW4OHLbbYxYH6ex23nY/5CIfPGksSFvH3CYhjjkiq3UjIp7OuqE
	 uZkjYfisLoUvwJc5x5e5VPAjAyZUToZZdoxFlxtgjstnBVYpMg4/NaMgM7OJzY0hB5
	 ucLGqDDgntkq7pk92yPLLlRLObDvjrow8aTZDtuKEHMTc2YvmFyJ3jFYp5o+q2jlAb
	 LSLOECidjEKFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7880406BB;
	Mon,  7 Dec 2026 16:18:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 581BC2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3E365406AB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fygE_tgjYz8V for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E7FED4069F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=I78UgjD1
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E7FED4069F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:29 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so35662685e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660307; x=1797265107;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yVXQCmkXpgyhui3LD2XgzHrBoElFJLH/jvFnJYXPFA4=;
 b=I78UgjD1hmEUjpnYIwf1y7z3+VtT989zJA9RFatIQjTMRfCJHNuuVyZ7LfliLp3IVn
 xDZzKEpje5hhEx90pbmx7tMV9Ih+N7EHs4IFASXPTKz3sDgv6Ad4xMagrmSFMrg3uC3g
 VOXqh9/E+wHDZmxBdOFN0g1YAQMAlGIv6boD60sa+8Y7D9EOR/P0yFwYi804OBHJG8fW
 KQzceLSizLUaiHwqnV6/F7MYuT8AgFNmFbtjA5Jw9XEOHo7uJByTUFDJjvDG0K1900Y4
 mHupTTadIpBalYbrxeQJSjgpla1eyEkp8BUi54jBAnl8CUox6QuGHpnpej55OR3vOMJB
 Xdaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660307; x=1797265107;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yVXQCmkXpgyhui3LD2XgzHrBoElFJLH/jvFnJYXPFA4=;
 b=mTAb2i31RG22zlrY2mfe+x/8mI6Htrj3nXaThgAuBuKhmdeUPLB/kNdsM7Ak71rMoo
 BBvVBbOOA6Yb+tgIwprJgVCsvlF38tw/pvJqB+8mnzDwMpgOGGuSmK2nscKnkdsTGKyV
 yFlWUp6ApCnmKEjjhcvaz0zixVqsFpcRTgvtibSMvswN3LqFNLKSw//aB01g+aZqYiVr
 MhFqFc6dCzUDRm3TIDksEJmpoqdeWMfze1PU0GuFyI544T/+ePb9L3rHAOwi+YEHI5tN
 KGu93hjzvSO22zL9KtqLy6rNzPr3Gbspv5dH8/PSOEoHfu38nkNk7KmPFNQ9PC1qMRSn
 kXmQ==
X-Gm-Message-State: APuU4Z/l1iw2dXpgHTcDhYpvSCs3RJLbjNHFaYkXmDR3nHOQck11lTjx
 ZTAwQSDnSIt4kVe5VQfYr8b0D1AKGbkJgrsQB7ig5wYPxu7mpi6OJhqaAmKY+5DjSxM=
X-Gm-Gg: AZFdTZfcpxtQOji5NK1XhOR6FiQs4uNM06DerRmeXqVsGERSFmurlM6BNLb+1ysDYtC
 lupkmwFZtX0NN90qW62cpQG4NTDCnZETqPwXGYv0LmE3oFH2ssY0CFaV4qcDLQLWOU56TkVZ7PZ
 EIC5bTYOFvhXPZcTa2IngeV7cMFDgNvK1vsGlSiu1RFIf9rSEjTM8WPKSoq9NnudHjwTNIWA4FY
 DZXHFI4CnUmAsY6ftfV3MFIfZf0qAfHUqVCOaUxtPYKC3FI35Btrsz50eRS5/jhgEU2fwM2/kFw
 hjLkm0mfaQuU6H2GpqEnjgnUR4GAnZ/c5gELFJh956sMqM05pNcQkCD0EpdQCGatFtvQrVoVJtl
 BEF5GiY9oFiUMFN5rMadYBGsBoUaAoV0VEn9X4cnkdqxnt8n52Vk6Ntp/ir4r0+PcnLOuOGLgpo
 wElsUiCZmGiwUUdGEDzrxuNjh8TqJhEDRFQKjfhXA4nyOlpu3MUXNVfxKJsu+whGIoxQ2JJT7y2
 rqYiLEr0RhRZPuiprFeGnCXMmzJWa8EbB16+EI1K+BRRVDiu6Md29F0Fzre7xBWxAAtzS7km4GN
 pT4vHI7Z7FH5iuDLfYjO7qnOvz8/BqfHNJ/kRVVWjvzM/fYy8BhQMRgtp7ESpYOOsTE26LgB0oT
 IiCRGcBAkVZOs94FoGoVfiJU=
X-Received: by 2002:a05:600c:a11b:b0:4bb:efbd:20fb with SMTP id
 5b1f17b1804b1-4bbefbd224cmr165805265e9.32.1796660307378; 
 Mon, 07 Dec 2026 08:18:27 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:27 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH 0/6] Add UFS support for the SpacemiT K3 Pico-ITX
Date: Mon, 07 Dec 2026 17:18:54 +0100
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ7CIAwA0F9ZerYJ4PTgrxgPWMqsJoNQWJYs+
 3fRHd/lbaBchBVuwwaFF1FJc4c9DUAvP0+MErrBGXe1zoz4OWMWSih1RR8CtqioLedUKhpvR2K
 maC8O+pALR1n/+/1xWNvzzVR/Jez7F/P913x/AAAA
X-Change-ID: 20261204-k3-pico-itx-add-ufs-support-0a14ceecf152
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the UFS host controller of the SpacemiT K3
SoC and enables it on the Pico-ITX board.

The driver is a port of the Linux driver from Yixun Lan, currently under
review ("Add UFS Host driver support for SpacemiT K3", v10 [1]). As U-Boot
has no hook around the power mode change, which the K3 needs to tune its
M-PHY, a pwr_change_notify() op is added to the UFS core.
The UFS reference clock, missing from the K3 clock driver, is added too.

The DT node is not in upstream k3.dtsi yet (the DT patch was split out
of the Linux series [2]), so it is carried in a U-Boot specific dtsi
until it lands in dts/upstream.

Tested on a k3-pico-itx:

=> version
U-Boot 2027.01-rc3-gf3441d4034b7 (Dec 04 2026 - 16:22:57 +0100)

riscv64-linux-gnu-gcc (GCC) 16.2.1 20260810
GNU ld (GNU Binutils) 2.47
=> fdt addr $fdtcontroladdr; fdt print / model compatible
Working FDT set to 4fef1aa20
model = "SpacemiT K3 Pico-ITX"
=> ufs init
ufshcd-spacemit ufshc@c0e00000: [RX, TX]: gear=[3, 3], lane[2, 2], pwr[FAST MODE, FAST MODE], rate = 2
=> scsi scan
scanning bus for devices...
  Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
            Type: Hard Disk
            Capacity: 122136.0 MB = 119.2 GB (31266816 x 4096)
=> scsi info
Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
            Type: Hard Disk
            Capacity: 122136.0 MB = 119.2 GB (31266816 x 4096)
=> part list scsi 0

Partition Map for scsi device 0  --   Partition Type: EFI

Part    Start LBA       End LBA         Name
        Attributes
        Type GUID
        Partition GUID
  1     0x00000c00      0x00010bff      "ESP"
        attrs:  0x0000000000000000
        type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
        guid:   eb86c683-a623-4230-8dec-cdf6cb5cc122
  2     0x00010c00      0x00020bff      "bootfs"
        attrs:  0x0000000000000000
        type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
        guid:   e07dc43f-5c9e-4cbf-a708-56ba027d1012
  3     0x00020c00      0x01dd17de      "rootfs"
        attrs:  0x0000000000000000
        type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
        guid:   0c273b03-c108-489c-a9a7-9c2f358842d4
=>

[1] https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org
[2] https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Julien Stephan (6):
      clk: spacemit: k3: add UFS reference clock
      ufs: add a power mode change notify hook
      ufs: unipro: add HS gear sync length PHY adapter attributes
      ufs: add SpacemiT K3 UFS host controller driver
      riscv: dts: spacemit: k3: add UFS host controller to Pico-ITX
      configs: spacemit: k3: enable UFS support

 arch/riscv/dts/k3-pico-itx-u-boot.dtsi |   6 +
 arch/riscv/dts/spacemit-k3-ufshc.dtsi  |  34 +++
 board/spacemit/k3/MAINTAINERS          |   1 +
 configs/spacemit_k3_defconfig          |   4 +
 drivers/clk/spacemit/clk-k3.c          |   3 +
 drivers/ufs/Kconfig                    |  11 +
 drivers/ufs/Makefile                   |   1 +
 drivers/ufs/ufs-spacemit.c             | 438 +++++++++++++++++++++++++++++++++
 drivers/ufs/ufs-spacemit.h             |  64 +++++
 drivers/ufs/ufs-uclass.c               |  14 ++
 drivers/ufs/ufs.h                      |  13 +
 drivers/ufs/unipro.h                   |   3 +
 12 files changed, 592 insertions(+)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20261204-k3-pico-itx-add-ufs-support-0a14ceecf152

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

