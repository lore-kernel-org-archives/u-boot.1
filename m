Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D1A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zzZOmPwT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EmcuBFHD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFAB180D0B;
	Fri, 11 Dec 2026 10:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BLA2FBHgpmYu; Fri, 11 Dec 2026 10:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A67FA80B56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983896;
	b=V+JbIWrrU1FLaPHlYKSAwR/4FLHAVFDkpDxgGj2qjbtMA9UrmIMNE676wvhuBHJWJXq2
	 vnS1fozY7WLeen2oFc6gqFYIb6/pJo5DfkCYFRXE96BCX/3vFJMdJjWUBo/ikk46J52iF
	 CLv1/0E12xYUnHcPq0OIzs/rqA3eSrCnXZ3oFKbzn1HWt2s0viCpLr0z6z4M3ZfWnFZ3I
	 IYAQ5T6kv8agqRjTQmML8pQQ9sQCT8mpiVn4r30/liWvdYZV7NTjgeTySnEErrdCGa3Mj
	 w0Cjz4z9HJo2eDgVSfZP+Q8kDSkdTCUKD/9BjkpJPwz7M9P4etOBtNPh9Oi8pgDceTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NUOBA/7qwItcndBkjALIfHlia5RKStDZ9uZbDfdOr/A=;
	b=sWI8I/Ho16NW2iBkRncV30kxDAMsGw3FwYeExOcd+Kmk02rIXbUlT/j8jIHAdbYbk4jN
	 4bByQnvo2Y5lOPcgGJ6HQvuiqMOmtHMYpSeNidmfse4JH3w0/WjMAuDCU0qz5qI6e6J+9
	 CwsyYIZIF2PZ1yhvt+kOh71UApTdhehfqpGzZhfy/hNOf5BEK3z/Cobx75rEz6+dP0xJN
	 kth02SR8fOaJwRRYph3TI02AxJmwfEk9Uml7vCYxyrNmPg8XfByGArl/GUh4dZcrIaEIG
	 EDRUnmVB/AGm/xzm+UBw94in1i+7qSIePAfdPjo2iuPebd7eTaogQEL8PdZvcP3Aesg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EmcuBFHD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983896;
	bh=NUOBA/7qwItcndBkjALIfHlia5RKStDZ9uZbDfdOr/A=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zzZOmPwTtN90PZL1hIS/rTBApJtVl6mJwYw8rgavDThhMjHppZ4Bgjqb6cEVoX7q1
	 qU+hbXIZEuc7kW0kvaI3qewi2s5q8nT5l35Wbkd7xs+U3RDbcMVxf2wQXL4gJ9ROrf
	 +Zize0fn7xlK/X4ZMpxtCL7/Ou4H6r75bV+ZB3y9jgEQSlIG/b2xJ34otbqBCp8f2l
	 V9/Hgz8ZnXI83q3OO7FE6ppabceb/fP/kU7qsqZvVgpWlXbqHwyYVSkqJbij0xEva7
	 kRRvzkAOVtub2od+k1XI0xU0kwjCiVM0DdeXsw5/bPZeY4uOnMFFQkvYKAE6IUv4Qa
	 V4/2DdAcfifEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A67FA80B56;
	Fri, 11 Dec 2026 10:11:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 799D4372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B728805CF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BMTqF5a5eaMo for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D2D1580D45
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EmcuBFHD
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D2D1580D45
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:31 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so469109f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983889; x=1797588689;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NUOBA/7qwItcndBkjALIfHlia5RKStDZ9uZbDfdOr/A=;
 b=EmcuBFHDpMKlZc4Sm9ldc28GZ/FCXfNUG+Se6WiUka5G4j+Ij16dmNLeQUKBOEqLkM
 4JTZuRpy0UlmHBz7hpYgwI3qXLv2TOdnGUQ2LvRJwZWVV+JEDYp/HMMYl8Inm3FlZ4k+
 lhZ8qFAX3lS7Qyo1g4uU3CF/ztVFSn7mDhpgusI4kyEl1xrvx64TWqkFemoFqvr8nAmC
 524ZnZU6eHaOgJHJ/GgzkyCPJx/F3xArFmkuG1tfUW995P414OLFmPE4pC2hYfJt8Dm1
 ia5eYHgcNlVUjPx3DXKUN/vHgbxcifG8CvG2zCLpMoshB4O0Dlz5v/j2WWVdtvARqFNG
 acrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983889; x=1797588689;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NUOBA/7qwItcndBkjALIfHlia5RKStDZ9uZbDfdOr/A=;
 b=Hylx0zhdsLRzQJ1g4K8N6hStgYibTmBvOF7LwB6IL3Pctta+LSJGO0PFNpsxbOlzwP
 SotDzwdcwcIkTpbqp5CgM541f2Ka0Kz55fjyJUGjyvfDCckKqwhFpW5+BixQC2c1V2DD
 MG3o2cwxFFN+slBtNWM1MHy7IN05ZQzhDIWYNdhGyA6JxiaNRWMmF3+yrb4RoNavQxYV
 bCprgqeZCQuATyxDZGLlnYuAU7/PBs9Fpa9kNpc11eNg0BxPi+iNosh2ZvOJDiWfdeDe
 Fu4T3TjpkNKcmwjVk/7l2/13Y497TPvpmF0vNH0uA12dwBqswHcCJpV5g1F5m1qr9aST
 JOVA==
X-Gm-Message-State: AB4q+uH6GF6ez8r147PPgu8CoSO135JUjy24v3AUdJktax/0jsYE9n/y
 GY3iiuyRazWPmwrJlBEf9H1qSLtreLO3HM9Ld9WtBLmnH9XVLeSKMHnio4I2r+BppTg=
X-Gm-Gg: AZFdTZcfptMslYXVnhBOCwNKV0RB6HOwH9MO/T2yKp31FAW/izLmb+HrJiEwAnFfqLx
 j6Brb/KJi+o4kBygTnKIj2T/bzFXOONXcUxbN1JkTI3cnqLSUXPX1RRFidl85y8xkR733Ii5tQl
 xVAu7z3D3XI3KFfET3pzO56UyJlbeHwAxonGW+lAKkz31t5/on6FmQ+5dFZgs4UWJySpr0m50sa
 R8AG3ecoinE1265GoxWDIN0iQ5W6+75oH2T521SC0BW+kOS0rhEtWEN8k0f4iV9MGO7HF2NHu0C
 7weAHyGdIKcaExkEkSAnDQfqE8ztamLcO6ZDhUIb+dGFC1n0bF8rkmwb7d7Woa70lFSfBmMkZrR
 iWzrFpfliER57zUYijm4eTNdyWI2bwb5NoAi28mhEN5b3c/wbOZTVLZuKQ6FVoYNTcTuBLFuiE/
 t8rSA/ehN1O/doOFUxIyQ4ST3+xQnYLYrCJznUFZo4xEIvGN6Id3Jo+IySGYS9MDVo8rusAFTqF
 661K9cwYb+Qg/El3/uLv3DwaR+3aEM1aZmDVGX7F0qkwkBwZ+eTRu7iu5My4hWY0L7fUgYvsKYy
 mIxG2TpqfmNCqMSvj3fWbTlNrZ3vyVmtux5wXAFax6H1YQ3vJxjdffNthspZSAL9ayQuKyiWOAY
 guYc7rHU3gl1ZmDBupZvSqozJrNWP/qBBRNgODlUu6LPZ6MD71x/eaCKBX6TANbui37U7fSSVDx
 N8+56ShsolBw==
X-Received: by 2002:a05:6000:4704:b0:4d1:45e4:6e12 with SMTP id
 ffacd0b85a97d-4e339d66641mr3669235f8f.3.1796983889419; 
 Fri, 11 Dec 2026 02:11:29 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:28 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH v3 0/6] Add UFS support for the SpacemiT K3 Pico-ITX
Date: Fri, 11 Dec 2026 11:11:27 +0100
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NyQ6CMBSF4VchXXtNWyZ15XsYFx0uch0oaYFAC
 O8uYEyMC5YnOfn+kQX0hIGdopF57CiQq+YR7yJmSlXdEMjOm0kuMyF5Ao8YajIOqOlBWQttESC
 0de18A1yJxCCaQqSSzULtsaB+1S/Xzw6tvqNpFnJ5lBQa54c134nl9y3lm6VOAAd74JnOrLSa8
 7NWw5O0x71xL7bEOvnLHbc5OXOYZgXPFZo0yf+4aZreiwLWjyoBAAA=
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
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
of the Linux series [2]), so it is carried in the CoM260 and Pico-ITX
-u-boot.dtsi files until it lands in dts/upstream.

Build tested only on CoM260.

Tested on a k3-pico-itx:

=> version
U-Boot 2027.01-rc3-g0b79b79bc84e (Dec 09 2026 - 09:41:51 +0100)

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

[1] https://patch.msgid.link/20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org
[2] https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Changes in v3:
- sync the driver with Linux v11
- Link to v2: https://patch.msgid.link/20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com

Changes in v2:
- wrap long lines in Patch 1 commit
- use the existing unipro.h names for PA_TACTIVATE, PA_TXTRAILINGCLOCKS,
  PA_SCRAMBLING, TX/RX_HIBERN8TIME_CAPABILITY and
  UIC_ARG_MPHY_RX_GEN_SEL_INDEX() for 0x008D
- dts: drop spacemit-k3-ufshc.dtsi and its MAINTAINERS entry, carry the
  node in k3-pico-itx-u-boot.dtsi and k3-com260-ifx-u-boot.dtsi instead,
  and enable it on CoM260 too (build tested only)
- Link to v1: https://patch.msgid.link/20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com

To: u-boot@lists.u-boot-project.org
To: Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>
Cc: Yixun Lan <dlan@kernel.org>
Cc: Tom Rini <trini@konsulko.com>
Cc: E Shattow <e@freeshell.de>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>
Cc: Neha Malcom Francis <n-francis@ti.com>
Cc: Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Tim Ouyang <tim609@andestech.com>
Cc: Leo Liang <leo.liang@sifive.com>

---
Julien Stephan (6):
      clk: spacemit: k3: add UFS reference clock
      ufs: add a power mode change notify hook
      ufs: unipro: add HS gear sync length PHY adapter attributes
      ufs: add SpacemiT K3 UFS host controller driver
      riscv: dts: spacemit: k3: add com260/pico-itx UFS host controller
      configs: spacemit: k3: enable UFS support

 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi |  29 ++
 arch/riscv/dts/k3-pico-itx-u-boot.dtsi   |  29 ++
 configs/spacemit_k3_defconfig            |   4 +
 drivers/clk/spacemit/clk-k3.c            |   3 +
 drivers/ufs/Kconfig                      |  11 +
 drivers/ufs/Makefile                     |   1 +
 drivers/ufs/ufs-spacemit.c               | 440 +++++++++++++++++++++++++++++++
 drivers/ufs/ufs-spacemit.h               |  60 +++++
 drivers/ufs/ufs-uclass.c                 |  14 +
 drivers/ufs/ufs.h                        |  13 +
 drivers/ufs/unipro.h                     |   3 +
 11 files changed, 607 insertions(+)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20261204-k3-pico-itx-add-ufs-support-0a14ceecf152

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

