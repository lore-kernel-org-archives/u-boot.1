Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B469F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 08:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ItWdbdK5;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SmOPOOqW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8283660697;
	Fri, 11 Dec 2026 08:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6TWEEj0fJnfs; Fri, 11 Dec 2026 08:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A48E160681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796976806;
	b=O6fHpwJbFL1tnk6UZXAUXBIYXfwdXWSwx8VFCquZZFjXAIzlFvVvMFo80V1VuajYAg8p
	 RSrMr13gdt7KuBk2FaQBNotHJXqS8UsMIAkEz9kPBgnIGAOBm0N3yVNxlUZsXs/hGRlTZ
	 +M3iyUp/tdDyxT8nXdW/oSaRxgUh29PhR1aas6juLKvsnQwzY8yoyveOCj9gz6aLcAmXA
	 VxQQqkHUk3QZ117ox7WA4zimw1WaTJiLx2FNGyM90Cx824PmmxeswaqQFuvLI+2/RuNAS
	 neXD9qQ5adiELz8UAOQX5JGcwSga7Bws+nznnubcDCSOxpbO48ctE/yW8ycmWj8Z6FA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796976806;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GdujzCG4/KIj6c8QAqGA4ytrNzx0+3X7udQpLBCwKpw=;
	b=PBM8lFeNzVk6VMCW7cg4EKD3ud0j/yUmo8mK3y3dPzMzD50Y/FNPlmOX3+M+SeOQnnZm
	 QlMPjyDaGM7WYdY5ijj+ECP/MBsIxfHr9dV0RX62tJaQyDi55qqy0iFLjWJmLW5L3UPUS
	 vbewwRq6/v2ypKaJEYxusQgywRea1ktj0MAIBfTGXVFrPPAMuMdzk7SjiG7JkMC80q6Hn
	 eZWzQEzLtvmrR/jPup2iPNURWqFWxRIbI2cZVuzfBgD0WLXKJLI/QZhUZd95WpBgWchnf
	 JjfZrtcEVbTLz7j/GZWPgpQwdUqdpwiQ6hiMGFCB2rrbI04OMFMijJEHVqB2DfJulng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796976806;
	bh=GdujzCG4/KIj6c8QAqGA4ytrNzx0+3X7udQpLBCwKpw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ItWdbdK5L3e1X72QOHRyT4/dSqYwFx4/Sz7oTOYWJxnS3Z57OXcU72ygS9hR50OOJ
	 tc/X1qBuMt8V3TV7UOOPrma8Ib91Q0Zsi7ERnBNta3kTrCN14oWB9qXM66KNZJALyw
	 eG/RHstdTGt9ga2Qi/Uck87VA/OODl16P1m9bqW5Hf/fuSFo2i8+ZrVInLg+VE0daN
	 7EoV2PxhOn5inVssel1VVnGzxljDtt5NR0wdKbFi1NBKkqGrfDcIPOwxVvFF8R4s54
	 EUkLm3fdRQmrFvWNnzQa8MFJR+gT8Bb2Srd/693yBNFuKCGh6SfNeKdaQo2zPifZOB
	 beKPzE30GW3Og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A48E160681;
	Fri, 11 Dec 2026 08:13:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8285D372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 68FEB40B40
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_mOvDBP7rhX for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 08:13:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2994240B3F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=SmOPOOqW
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2994240B3F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:23 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso478549f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796976802; x=1797581602;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GdujzCG4/KIj6c8QAqGA4ytrNzx0+3X7udQpLBCwKpw=;
 b=SmOPOOqWbTLTeisoHx03Y2Mvyy5QpDW0BgoSnxHXaC14CpXUK2Di90LA137aJhAHFc
 S4SUpJCcQdQMFJdXbl45WYeInkmVnedDuetkZYd1aLV2tBvnDNlT31HJ8TAUIp+H5e8L
 NdIB8ddX7xIvaePC+AoijnmByh6nvpBabumbFzQbeCNb/zMAwSSSKTAeZ8OzOjx1aKmF
 +oZAD1dDHjPPnlAZrZtu8X4tbdZD4IVbwtUDXqgn9IxC5sjLlS7ArxpSHC/xXA9HIRrM
 CXBJ9muwMY7kQcXgBjQC5Sc6ktf1GrIYewKNnLqLc3lNAvXIh4Tc+QhmeYzutez4UA1a
 kYlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796976802; x=1797581602;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GdujzCG4/KIj6c8QAqGA4ytrNzx0+3X7udQpLBCwKpw=;
 b=F7Ij+fxpaauCa2wV3AwfddR0hYtxeDYF6z+jHvZBVbiHcb9KOIgaHFaBtHwP43cfLU
 4DouwD/kAG+Dm444Zi+UhRlPJ6Di7VNT9vbLwU8wbUckx8npO3fHrozHjUC+f5vJVK4q
 Ta8gux72YBMvUZSglTQrEysrONzuDf1u5r+Gb0vxcxfGohz9xUJq1iNuQYwT7sE/bVf+
 Vs+duLV1a2x8Nxx9n1Yx/weQZyWjj943M4UlU7hySycSqkXI4vZeocqQ1Uri2sHds6GM
 0L6K30JpiDkShTrZgfKY0ybS5di4NCaRC0zo8H2duNsvhgaYLQoGA2hYsTeq5+C5mH4W
 qyMw==
X-Gm-Message-State: AB4q+uFJHVOvuyWe6oqR0utLMAbGSPz99mJvmEsVWFgpH5lcVthOXZB1
 oI8qx3e96S5UWyjbjT6iUQv8+yNApIfAHODXAA4S8wjt4BSKZLGoiNMhx4rwDftFLMk/d7kPTCw
 15m/kl1Y=
X-Gm-Gg: AZFdTZdLkbcx602rVEqIp3xQAYWbCslFC3+w7RzTTQN4WRuPrvDdf0517HiDIFH0ffl
 AmMWLfQYluGaZ4aogDP2+LB5vRd0VtATbU/MVD84U4WRn63RdCJDcAkg82XkvXkggi8jl64XTm/
 N6qTL0iTY7sQwDfweqvjc+5H8ACajl9ukNvoP8yem8Dmkn3I65nWJXoQn9ffiMR+9NSPAHiZ/YW
 dRFueCDEVHb1RJzCZN1j5jX4VxhGKtKeFGWmQUn+BW2maoM2OGZ3jE+MnwtmqIFaXXXOcmRQ1pC
 URKNU3WQZAv2A2IM2v2PBM5VaeqlLs88gWmCpcMoAnrroOlJQzkkkMakSiVG3JE5F5hC+j/irMF
 +Px9MIhmhxz2x4S/4VvajDDaGMmiD3rOgV7L95OyEv6pyskQ8AP+FWlg020Fs9KyLWLoV11qkd+
 PgC8jSjmVYsMnTe70Qh1zYdcTaZtRAmyJvt5CFoq6WUIXjrmBTNkjN7EicxsoUeDm3InQJQ/onb
 nhSroD6wzslPZ4EgcVIHKLJ0SNBneIFDFXDI4qfE5WJr/yRRkgil9FD+fZ0AX1nvbbaKG8J37GH
 fHD7vJt4i/fP/VCEm8mz1wgoSTLxHO+W6Kv+EApPC33uCxyT+uE4kfQOrgW1BFgeM+hiCQRQOzt
 VULV92ZWNiWGhKfjE/6pGYzdELEX33AmLRqWI8gaY2xWEMZZkoEQ5hFjSb/zt4TQUfoEt3ouMHH
 +bK3n+YTbm0EF1OoQmGzLZkVt1RHGGJqlNuIPg9HEzWdwWfl9DPBIb8sL/MgJ7OfrShGiCMCHZK
 2hks+zfYQ5+BEsITddUc3rEFb/Yc2WLWnA2gz7YF699WXhijZPqO3PbjNTu0iVKURkUwOjm5jxr
 zF+6xt5DapMPNg6EAydpXKF94YA3sfjzDLJ7u7U/p7Wgq9Hw4wX1uI1qsWsrQqRRTM8fqCNVmTl
 xdCVBnwS0Qm1pphepsjnOIlquASdCPsf0Sl37HKVrZxsNRdGKwHYCASmDeRldMKg=
X-Received: by 2002:a05:6000:45c1:b0:4b7:6ea2:472d with SMTP id
 ffacd0b85a97d-4e33afbe287mr2130604f8f.7.1796976801944; 
 Fri, 11 Dec 2026 00:13:21 -0800 (PST)
Received: from hera ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f8b90sm3750949f8f.1.2026.12.11.00.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 00:13:21 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: u-boot@lists.u-boot-project.org,
	trini@konsulko.com
Cc: padmarao.begari@amd.com
Subject: Pull request for tpm-next-11122026
Date: Fri, 11 Dec 2026 10:13:12 +0200
Message-ID: <20261211081312.24152-1-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some TPM changes + a minor fwu update for the TPM tree.

The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:

  Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-tpm.git tags/tpm-next-11122026

for you to fetch changes up to 5b402ff2f292e3c11d895d85f217c9e21203cf32:

  fwu: Constify driver ops (2026-12-11 10:06:04 +0200)

The CI https://git.u-boot-project.org/u-boot/custodians/u-boot-tpm/-/pipelines/2398
is all green

Please pull
/Ilias

----------------------------------------------------------------
Start the TPM when the tpm-rng device is probed. Before this, RNG reads
When the TPM is the only source of RNG, we never initialize the device
unless tpm_auto_start() is called. Start the TPM from the RNG probe.

Constify the driver ops in the TPM and FWU drivers.

----------------------------------------------------------------
Marek Vasut (2):
      tpm: Constify driver ops
      fwu: Constify driver ops

Padmarao Begari (1):
      rng: tpm_rng: start TPM when probing the RNG device

 drivers/fwu-mdata/raw_mtd.c |  2 +-
 drivers/rng/tpm_rng.c       | 17 +++++++++++++++++
 drivers/tpm/tpm2_tis_core.c | 22 +++++++++++-----------
 drivers/tpm/tpm2_tis_i2c.c  |  2 +-
 drivers/tpm/tpm2_tis_mmio.c |  2 +-
 drivers/tpm/tpm2_tis_spi.c  |  2 +-
 drivers/tpm/tpm_tis.h       |  4 ++--
 7 files changed, 34 insertions(+), 17 deletions(-)
