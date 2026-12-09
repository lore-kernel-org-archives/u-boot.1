Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA99606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fq7pIBAD;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hT83Faod
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3718340556;
	Wed,  9 Dec 2026 09:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XbjRFT91vElo; Wed,  9 Dec 2026 09:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2314F4053D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806990;
	b=sWDHkDNEj1j9mmdEEmCYQ2VCyIX/Ih0naK4TwpylI6lcFc1fLSHLGg0zivLNPY8nElo4
	 M0ObNnu1eVfsFNyzTZvdV4hctPDCRuK9L+C6ctYO4djQ7ivQIGZTV2SSFWo47CLovO6zp
	 ugqzIJ+sK+J1o5RrOd1r5cBVu7bA2W8RCA3ZqSwZjIS1syRhKmGeYRfSZpr/Mfgg1eI4M
	 fdI1UysHJ1RVQY165jn0R4fP7mVBAB7M/Zm6m12LSGiH/we2GBsB6To/sNMPmzaasvwjB
	 etoBhIQFSBQseLoxXzyyrgxNOEJV+2CXV7E0grm9JTlQMxnOD5t6s//bnxSNG962DKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9ry/nGXJV97ghjHUc3a+3tJIT9U1jJWX7r/I2BqSsSQ=;
	b=rKn8lA2Ly1J8Bo16AuLgrxdv3GVMrv6vrLnFFUDbZLdnhnUGa66jqucKcaiIHWC53bri
	 4GecNyUiLi6qaZuZ5m8ISy0mRUCupvNU5UiZSIuoQkg+JOvs4ueMQONSpbd17cI9RTGKV
	 6HFte7MfT36EvvH+McLgSBeDHD44OzXD5zVQ7myx3n1Eevkllkz8VdISygdqgw17aTrdY
	 U+yiLGoT22Ydso9xkZ6CuVXDgz1GWzue4Vth1IQC+PTFuqI8W+3UKzgJbfErax31QyYDZ
	 HVgEmFYDEwnyxuG91mG4MK9GGcJ2r2uOWeznxJaQaus/sEp41xWQuKt9HLVd3D8+Mjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806990;
	bh=9ry/nGXJV97ghjHUc3a+3tJIT9U1jJWX7r/I2BqSsSQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Fq7pIBAD96hQyiUgbC7xWZL/h9faySHd0njdiyElC01jxLLAj+P/sIy2YUt8qZOKx
	 Qrmup8ZGMdosMBpqpMeXGDC4KClHy5ZARoQOZusivq4xqK6hrTtwoR6H2YDw/skKHt
	 umUpqqfYue12VCNKOd6ER07yh94BVE/AeDGPDknD6COcvzohPp7A9NStRN2zeIjgJr
	 B5+3xrM3idO6cwNCfvhtZQykuXCJT6fSJboCcW+LtqQcU27k1axZ+EPK6sIB6MqObc
	 H9jFstE4bkj3xT9IE3XVUZawWthnFcsbTRAjnULkbyIE3Gg4HpFzcZqTFEtnaotuVf
	 BdUf9560qvaUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2314F4053D;
	Wed,  9 Dec 2026 09:03:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E115F2FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D23F260684
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TDj0uiTCE4ig for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 91993605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=hT83Faod
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 91993605DF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:05 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so4610165e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806984; x=1797411784;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9ry/nGXJV97ghjHUc3a+3tJIT9U1jJWX7r/I2BqSsSQ=;
 b=hT83FaodJRjI1ByyfGJnq4g4L3DswvaN67D9TfA9BdwrS6JXx9jMwGpIaL+/ebr1/i
 1uY4+h6DtKhLi4opc05O5CNFxFdwoFUdmE2crL4bwnXKW9yXSo5c0CqW3qwbLAuJhEqK
 3i6pMR/I08bHunBi+rwwxy8SsEFxmn7IQQjPGpUu2bUWhgl0LYrziaE7dDe4U07WEV5M
 7L/P/I6gDjojBYChMlaMFzfFbjnD5itXo6qVSqGckKyIL8TT/Rw9yKx+0zLqax1kLW9Y
 LUAiXW7CV7Q07u5xWw7uhWJ7B4suKmSbeQlKMh/A/7nOvtl9/iguRv5RPqww7DgQLk96
 VadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806984; x=1797411784;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9ry/nGXJV97ghjHUc3a+3tJIT9U1jJWX7r/I2BqSsSQ=;
 b=KqNECZJU3XdKcTAI/H1WmbXRXdrXIEgmHoOlm/k3BhtIbn47RIkdMXZLzNyQoWrg2P
 vgtsPaW4XYHcepJ66C9uvPD8xnkvcnSBEkraXE75PZlz7oMpy2CSCmQAxSaEkkD4AZvP
 yxgqDIzSV2BFmeKDsfJiBfAsQPc3FVH9vC3tEhlHlBEsMgnQJ6GMc3NcPSew/o1vC6XF
 d5hpO9Ft7AbUWXhY4etGLFdC+E4fVnAGktnAyiiTzAxK44M7cJOQO7+2J5GLmkVMczF9
 4RRYokKyuDvFZ8+FtBkR4KhINXdT2kxPsuUDP/dIAiB2vqLOvMUt9q1GEKA4ScDKXfb9
 mGXw==
X-Gm-Message-State: APuU4Z+9pndeN6Bw3rcqPzWMXU/lFg8ayHEqlz5KqwELN31LEvWjTsWq
 kbXipmV8dwhdqbXbWA0+aNnMA+uGEQi45MinVscJew9a4M6/uWDyskQhT7zeYmlayOE=
X-Gm-Gg: AZFdTZeRzTr5NahcSalKKSQlc95BMm1Jk+E5oPmguZYSBSFvz9VS6s+f2bk8cMtZZRQ
 53/z0esOHrEU5JGEEO9qCFE5iSjIdtfyoq8L2DgHM2ezshAaEyyq7X9nxj+b1Cqg1oEJvPgFEXV
 SANq+JO/c2tlmsOcvWVHN5XTN6Tn8AGesACKuZtJn5xocYp2Mz/uZDnryFvhb2HCz8oX8OKs/k7
 DfrX4Nx560BOQzeABY8tJ/qe43vxb3KkQ9hKxVLPUQ+LvJj6ifCOqhYfEAmgW2TcFEO9JW/6FS3
 4H9em3vLMnKgD8hTNYj0cdPwngXSLCkbisPwIgQtUEpTq+qX7jz/HqUX3gTkMzEL1e3nKRewCxP
 kFfR4XjvZhdy2SocASIr/+4nN6pb1lJU55kQOQIyQeuzbzZQe+4rCAupgApIuHJ/T5x/Y+scUfj
 VkqASspivGoc9xX1PfHZceNYcwhGyJ6ZGJERRIAJzQQ042TG2V2u25C4LDxIjtKumM2cCq93QOZ
 cuUja4loAwNNm9ZPa2dOvtQ8wDbpt31xbdBuSBYe2XleBLrhjwldkOiko0+bUd8lhjrwIVxjcAa
 Z44wGLjB+aaE5TlG+4UiE+GX/2KjIJ7fuBJAhuzN2kco5fW9L1gp8lUoRhwZwc/j6eSdApQgaA4
 PKTGRMroi3/C89KzhbthZABLXPRF8Id8DgnExSp+DcXneen+Bg0seBzXdMU5jSNfq1lYFoJzZJr
 EuaMNJ1LhASw==
X-Received: by 2002:a05:600c:19d0:b0:4b7:6942:39bf with SMTP id
 5b1f17b1804b1-4bc0ed48d1fmr35034785e9.28.1796806983561; 
 Wed, 09 Dec 2026 01:03:03 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:02 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH v2 0/6] Add UFS support for the SpacemiT K3 Pico-ITX
Date: Wed, 09 Dec 2026 10:03:30 +0100
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NSw6CMBQAr0K69pm2IhpX3sOw6Ochzw9t2kIgp
 HcXMG5dTjKZmVnEQBjZpZhZwIEiuW4BuSuYaVV3RyC7MJNcVkLyEp4H8GQcUBpBWQt9EyH23ru
 QgCtRGkTTiKNkS8EHbGjc6rf6y7HXDzRpTa5GSzG5MG37Qaze73T6exoEcLBnXunKSqs5v2o1v
 UgH3Bv3ZnXO+QMIiCfl2wAAAA==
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

[1] https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org
[2] https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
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
 drivers/ufs/ufs-spacemit.c               | 443 +++++++++++++++++++++++++++++++
 drivers/ufs/ufs-spacemit.h               |  64 +++++
 drivers/ufs/ufs-uclass.c                 |  14 +
 drivers/ufs/ufs.h                        |  13 +
 drivers/ufs/unipro.h                     |   3 +
 11 files changed, 614 insertions(+)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20261204-k3-pico-itx-add-ufs-support-0a14ceecf152

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

