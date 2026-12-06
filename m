Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65437606A339
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WQDDPFjU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeG6IO0F
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA3FF406EB;
	Sun,  6 Dec 2026 12:43:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vvWAQ4jQwGHw; Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95D21406D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796560991;
	b=ZIQOrDQWR3CegAt2eYkOezKvVJZYXkMTvYuxbudCFa9V6LCGDXtSarDA/ILU9Iqv+I0b
	 qS2E+BraG1r8bULz+3eKtuUE9vJYoLDG9TkDkAtwnIJRKGH/FVz/3itOSSxrw9fdxNkOD
	 +ebP0cPKytnpeu4s+eSKJVOePsdw9LuEG4l4J8n6VT9lc9gH2unxSHNhCIGMCBrHP1d/h
	 /eOUfoea1jll3l1z1aqgMuZ9JheV/RG/AoIKz7N7fuBkxnmO9gunJYZFqylSPbEmePSRY
	 ujvd1VfTd/nJ/muOpGZk4F0398sGqJY2XSmLb/Q3s5fBwVN1Isx8PbWvrFe9TXnjX4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QOfZ1v6nbIzkxm3vGCdJ52T9q1sfAaVlxZBTElVraxo=;
	b=Maf/7fdW31/HJi9itCxeOdugvI83IaeDE2bpVESVfw/UFeLo1xmNms51dxomVPkZcKmm
	 oq9dR+dH85qc/gzRbcgA+ol5NPJrOezUJSn7PPAstUaviEQxjTf963hqMTf0ced1UsHjW
	 c/hNIqVl5gnt9EchCXUx265qCcs5wtuGHyPkK+20dSWKgQfYGEUPv2OxW83+J31SFVft2
	 iVRZKOKSGrc9Oo5GkHKU0VJwEoVofZJLlyKiLTKdRodAvLXAgYt8vxi324+lp13ZCg7kc
	 q85mK1FcRNjWQzXodQnz2jCUQiECUUbYUu8RF1gl8s0UwCiz4oVzYpTHYvjAnBdN5hQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeG6IO0F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796560991;
	bh=QOfZ1v6nbIzkxm3vGCdJ52T9q1sfAaVlxZBTElVraxo=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WQDDPFjU0YyQBYi6/SBsLQLb24aStbyKjDcvRtvuR6ezfSwS/jqokhXu+laaCyeEZ
	 qaEGILCzuHXsWzMMaU26Fkg/sH/WVVpLrfxUiplUymouDK8N3CW9LJikIf7EqpOVpb
	 lIux2mjLTdKt6ULc5ykOakynrea5Xuo6wzmoZGYxswscugWjWFWQqoF6AVrYAleuKr
	 VgxLirOLksWuNmTg+uvY//EfZC07baGQV50wSvSDfcCbvjKidoxKxCN4amPMeN8Q10
	 usbuusvVj/1VSWPfiEBd9Jd0oCdq8L1hfxLeY5fccZwlve7ZHek7WBWhmSnO2ieZkO
	 fTYEV+OIixaGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95D21406D6;
	Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EA502FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 54CC9406D6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HpcZqkGVDWxz for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18DFC406C7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QeG6IO0F
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 18DFC406C7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:08 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71ac798b8bbso1291965eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560988; x=1797165788;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QOfZ1v6nbIzkxm3vGCdJ52T9q1sfAaVlxZBTElVraxo=;
 b=QeG6IO0F2TCnbbfUEoCa3ByuGvwTw6aYirj8IOmsCW+sINOACzm/Y2yeA/flGvWET3
 CFy7C3JfCcyNL9+AIsw7/E5Q7vl/87e5zJrCEc52qZmWzfnHeWcQ+cHybvBwZp97mfdl
 Vp1dlNhRZU1JSJ4dwLbgj+h9NBRdm9J1aig87UH+gmzlGVOxw8qQHd6hHNS6n+fOOrzZ
 MHaXQRSN3uNXySnsOJQNFJfJi6e2Vz03WKXoU3FFbDlRlFHp9HeLrjNSKhBaEelQAxvG
 AVd+kpjlcXxYsjvkefo0KKlhSVVljdQTCz8J7mFRsJcGvjlwyiy9H+Kw+NzJ/BWJ+zX3
 5Q1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560988; x=1797165788;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QOfZ1v6nbIzkxm3vGCdJ52T9q1sfAaVlxZBTElVraxo=;
 b=zLrT9hbBqdiA+hutCxsZ107/OQsnfzsF2Cc971OJOhXeZHAYJOYgxcuc0FhKhzCEk3
 OYWDqb8+lsJm5IIrLjRs/RdRMs1gL8F/7y/qPG2s8FNJVxMdmap7PIppvMbqAflcIJk1
 DBIRgjRbO7QYddDjNg8x7PIqWt5gEygTAHPGccazC5R9n106EWOpMvTUgq63pVSj1En+
 LLF4cN6+/LysEiLljkyksTqCC2IrMrkLks7QpvcTeKStqQdcShQLzH89d7Grwp3w8jYJ
 37nkfvjh1flfTFkS7mVD6J9YMz0Q63TER8xyxSD8V3IHalseeDX+jxLJwY9X/MRppoHf
 8A+A==
X-Forwarded-Encrypted: i=1;
 AL+hErEE1An6UMVAGAGNASWiwGrE+MlucstbyjwzmGeiewhnU10MeCUcMlqmdvBFMI8/3WiXmK/Ld+A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9ZTUZTqNxB7qAodyBK73AIE7ufP1n2ZFAXQ8qMVCfpluwhqZaJ
 VAaMU1OnzoggdXOiuQDlb5/QyKXgUl/rkqJl+/ekJaF3UJhBalYITLgy
X-Gm-Gg: AZFdTZeRI7BZ+47QvpZ2exeJrRTTkAf+H2W3UrJgBvbH3QG/VUaRPOuDhDVWqk7gFPp
 5A1UIuu89vl86tN4TFUmJnvvadwxE7qzCiHe6+KXyUTtXJ0ayWGzeAya1WWPUDad1ta2UMjXu2/
 Sl5tVBiX2MDb+X2l+bWU42800nyVGU1WqwYiN1kVdcz1atMiZOUq6b2WlljPA2KFp8e5waLeDT2
 Qtpy3Bjw6tLG8R2AuPDNAMn4z0gLZzdmnLO0zegPRZkr9C64mfelOZ1dtmN+7JC/0KGeHvqkPEK
 XoLw4VrGW/Yd/lssD9jb0ghQEs4L0g6OC2d2bQxkYwm2PB8L51XIgTM9jQCN0TZ5HVKxnBy1k4y
 Gqp4sAWVqZVaQ/bYB9wka+8fZ5Lq8hkkm6h+eEk++wWz7Gf2UMDGjsi8ZFKEHH0TIc+I3ePI1AL
 iLkc/aupmYPWmcVSuQPPQt3dXj1rvNxBBQLlGfoejZwxIaf9Zroa1jWUXWen1BbSAhCidMchhXJ
 4OgahzqLc+NPJYuC0RUCfeAIpHI6Pm2CnrjTM4qos5/hIz9DqwZ73A4096loaRnxKFJOSLv7WF8
 MYWQpXuCKKcUGoS/gXAXv4sU0gnCa32ptSW/PUBlvJ8jRts+ny8D/3fKKYoFboyc9RZfFGORJHL
 8HL+tCAemeUdaeQwCIgEDZaydtk/cikI+OFWriA7512yjGoqYoV5Eo3NHH96kJ+Xu7DT3uU79BQ
 bv3/P2s0ElguAzdpJA672/ZbUE8amtPhLuegifHhSK0L7YfAD9KEt2bg==
X-Received: by 2002:a05:6820:7097:10b0:71a:f637:e5ea with SMTP id
 006d021491bc7-71bf20703b7mr4173435eaf.22.1796560987664; 
 Sun, 06 Dec 2026 04:43:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 00/29] mtd: rawnand: fix sunxi NAND timings, transfers and
 ECC handling
Date: Sun, 06 Dec 2026 05:42:57 -0700
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAyF4VcZuTawtripryJe1Da6iIvSzDEYe
 /fF7erwc+CbQakwKVyqGQqNrPwRC3eoIHVRnoScrcHXvnG+PqL+7j0PNjIxSpSMfWR5sxA+eCL
 F0WHIrqUQzimdIpj0LbR9Bl1vexvzojT8aViWFRW+/BaHAAAA
X-Change-ID: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On H6 and H616, using the A10 encoding for tADL or tWHR can select
no delay when the NAND requires one. The first three patches select the
delays and clock from the controller's timing data and account for when
read data becomes valid. They replace the timing fix posted separately
in July.

A failed NAND command can leave U-Boot returning data from an unfinished
read. A successful ECC read can also return the wrong spare bytes if a
later command replaces the controller's ECC status, or if an erased page
contains a programmed bad-block marker.

The remaining patches carry the transfer and ECC fixes into the legacy
U-Boot driver. They keep the byte count for completed pages when a later
transfer fails, preserve the physical bad-block marker, and expose the
same BCH-protected spare bytes through automatic OOB placement as Linux.
Both drivers select the fixed A10 or programmable H616 layout from
controller match data and use the same calculation for each ECC step.

Program and erase now return an error when the NAND never becomes ready.
OOB-only reads report the maximum number of bitflips in any ECC step,
so MTD applies the same threshold as for data reads. For multi-page
reads, the OOB offset applies to the first page only.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Timing patches (previously posted separately):

Changes in v2:
- Split the A10 table refactoring, tADL/tWHR encoding, and H616 fix as
  in the merged Linux series. Keep the existing lookup helper.
- Account for the longest encodable delays when choosing the clock, and
  for tREA when sampling reads without EDO.
- Link to v1: https://patch.msgid.link/20260714232001.491769-1-james.hilliard1@gmail.com

---
James Hilliard (28):
      mtd: rawnand: sunxi: group the controller timing tables
      mtd: rawnand: sunxi: describe tADL and tWHR delays
      mtd: rawnand: sunxi: fix H6/H616 controller timings
      mtd: rawnand: account OOB bytes after each completed page
      mtd: rawnand: check legacy I/O errors before counting a page
      mtd: nand: sunxi: report and recover from controller transfer errors
      mtd: nand: sunxi: pack one byte per address cycle
      mtd: nand: sunxi: program the user-data length for one PIO step
      mtd: nand: sunxi: write every protected user-data word
      mtd: nand: sunxi: position spare transfers at the physical column
      mtd: nand: sunxi: preserve the ECC result before reading spare data
      mtd: nand: sunxi: reject ECC layouts that overlap the bad-block marker
      mtd: nand: sunxi: preserve the marker in ECC page reads
      mtd: nand: sunxi: reserve the terminator in the free OOB layout
      mtd: nand: sunxi: expose only protected bytes as free OOB
      mtd: nand: sunxi: skip spare transfers on successful data-only reads
      mtd: nand: sunxi: use the ECC page path for normal OOB access
      mtd: nand: publish a device only after MTD registration succeeds
      mtd: nand: sunxi: finish scanning chips before registering MTDs
      mtd: nand: sunxi: select the protected OOB layout from match data
      mtd: nand: sunxi: derive protected spare offsets from the page geometry
      mtd: nand: sunxi: avoid redundant PIO ECC register accesses
      mtd: nand: sunxi: share protected OOB register accesses
      mtd: rawnand: propagate ready timeouts through legacy NAND I/O
      mtd: rawnand: report maximum bitflips on OOB-only reads
      mtd: rawnand: bypass the corrected page cache for raw reads
      mtd: nand: sunxi: advertise subpage reads with the ECC callback
      mtd: rawnand: apply the OOB read offset to the first page only

Richard Genoud (1):
      mtd: rawnand: sunxi: validate and maximize ECC geometry

 drivers/mtd/nand/raw/atmel/nand-controller.c |    7 +-
 drivers/mtd/nand/raw/davinci_nand.c          |    8 +-
 drivers/mtd/nand/raw/denali.c                |    6 +-
 drivers/mtd/nand/raw/lpc32xx_nand_mlc.c      |   38 +-
 drivers/mtd/nand/raw/mxc_nand.c              |    8 +-
 drivers/mtd/nand/raw/mxs_nand.c              |    7 +-
 drivers/mtd/nand/raw/nand.c                  |   13 +-
 drivers/mtd/nand/raw/nand_base.c             |  338 +++++----
 drivers/mtd/nand/raw/nand_util.c             |   17 +-
 drivers/mtd/nand/raw/sunxi_nand.c            | 1026 ++++++++++++++++++--------
 drivers/mtd/nand/raw/sunxi_nand.h            |   22 +-
 drivers/mtd/nand/raw/zynq_nand.c             |    8 +-
 include/linux/mtd/rawnand.h                  |   10 +-
 13 files changed, 969 insertions(+), 539 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

