Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC6E606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tEcR5hNb;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KgdAc3KC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACDA24057E;
	Wed,  9 Dec 2026 16:36:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vY6GvA-ORg52; Wed,  9 Dec 2026 16:36:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9CADC4057A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834176;
	b=XVM8Iu0n2sTKYtOek3ktH0zSxBLUZDbLvJqNg60cD4pHDWdPegQyIS4HwqP8+xIzY+Fc
	 rhqeYmuWIfKU27KBt58ELvf1UECXfnbexIVYtXGm4aS5F5swkMxWERSECg9mPCKmcQZkD
	 zHVKox8IDJ1Cg3sLUI/nmyFw+jfJhOxt5sUgQcuzd4xlRV/QFub+kBXA54FuQZBgiv2Rh
	 8SQBjThJ2GX+ZXnOOqUAulKJcS2o6GP7WoNJ3b8SsljIANf90vE5+CdRZ1aiiTYAED4y6
	 yY7InRlyzsKWKkYWXTDsLJG3cqkGpaOHwgKRdh0+hq6VwhJSt1BO4LF8SLnM6KsaFsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=liCeleqofCN5JuJhl1xbZbzZVU2GUZZrpHFlhLoVqi4=;
	b=At+FTMuSPiiQ7q9mXyoHZ8dynAkj4Ms8dgMHxsL4SRvDinjlMhNCXmqf0abnzxVbbAhL
	 xyXBdRtn7ZdtxMDFm+n2kxkZl4Q4nOSr3pXvzuX6pu0OFKo1WCajXCeDylYXLog2KqxmW
	 VkBoeDEn7UTH5oKCKwG5IsRz8koS2md6RdDnIa14LGcK5mvtSClsSU9MZeF6K9x2+HQX6
	 j+e+eUHO6u71eTPbyuM20yeXZx19pBnYoWOfGc0ySm2LNyBKD7Cl+EaClLT7TTWaE02Fr
	 1niLjsg1R5ejUfUO314PXKnlOifD3Oq+9zRD7Wzt2x5Z1z9UemBfanwpeElwe0mNFxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KgdAc3KC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834176;
	bh=liCeleqofCN5JuJhl1xbZbzZVU2GUZZrpHFlhLoVqi4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tEcR5hNbuIoXoRKa1SRIvAV1Wx570zco3d5bM3O7B+DSAe6oYxZ4BvFjtxS163yUH
	 Xs8/wVzBm8iqTidsGIDIEvfK0TD6uoehdxAR5VPVh6qMDw8y34XmBcFh8zOwFyVpT3
	 OCC4s/6u9JcNW0xmI+XUOotGflkDQrOAcz+CYTVe15kxhCXebFkksnNeruiWFEbSUK
	 rVweHJ8q4HkBiHOMRlUHwbA/gp/IeA1dmW0AdpcakyAud6soABmtE3KytXMJuerqBz
	 96869G2pnO4dhASBnp6Dgoi/tjpFTb7EJBcHY5P/+X7x4Xbx8SglggXaJKITXbOcCc
	 GZI6CqByhYr0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CADC4057A;
	Wed,  9 Dec 2026 16:36:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11A9D2FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EBA344057A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74Fv-H2wpjxj for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:36:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B7CA040550
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1129; helo=mail-yw1-x1129.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=KgdAc3KC
Received: from mail-yw1-x1129.google.com (mail-yw1-x1129.google.com
 [IPv6:2607:f8b0:4864:20::1129])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B7CA040550
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:12 +0000 (UTC)
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b4c2da74c0so6617377b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796834171; x=1797438971;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=liCeleqofCN5JuJhl1xbZbzZVU2GUZZrpHFlhLoVqi4=;
 b=KgdAc3KCQLiBHDrCbb0Op8JNcwTwGDTEu+JAk4KURNotA0lSf61VmtjRnWNK88y0tS
 5jXb/NUbsO9D66LQBU2QpBynTMkpQ2feYwS1ONn505aQ+4PanInt3xVDpPdLCG7DLRDW
 aEZFXlwlwwogPqsXejjDI/H6yTdjHUtNfpfAknJgqkDtSuyI/rteUuQCNHyv6fSIvGF8
 1/i+1/JNbJhw2ftNFdy/rrikMO7A8lz0zSrOELF6scH1VX0gRoEKbaPLHBvPO30jwkli
 qDhA8YDZYgt4vJhQXsAKErRKImavKTfLTF+QJoJV9ccBgQ4nLgnbdkfzYrhwojQLIcxK
 uang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834171; x=1797438971;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=liCeleqofCN5JuJhl1xbZbzZVU2GUZZrpHFlhLoVqi4=;
 b=IHhAeUT4u4pcOBlNqUxWAPV3ib2Z7MM406O9+w/VuRa+rTHxaZtNHO/rUGPYmDDNYe
 ysqx37WyCU8MxpwZYFkl2bdsZiDE7YnOb20H0PMS/foaZr+q7wT+iSYsF7cn4XPEXc6J
 waIeD0jDXuadSlAuHs7vIWFQRBWhuNESyDeIz0LN2sLI4fEM/2PGjQWxj1T2tXOp+K4b
 F2PHf8vS9GY8MuIe/+/5b4kgz/mpHl5zqoP1UMR3+cdMI2D79AfW9oQsuR3bd+qJzBv+
 KIr4VgaCPIpuDa6niasTlzVPNeii9m68sqHcrfxOaKamt9/QRWvcGWOvCMW9ARBHZN9H
 /6Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErHg7STX8hKk/9ud3Pm0S4yv1tvWzlW+vqY45mQQVCTUTE9zssf3QSxvD2oFXSTxfkzmveRQ/zw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8+u1p/FGicVkkc1zTFAJSfZytx45Tr+xl8MySDgWfDFRCdx4RI
 gop0cM5ii+n5z4E1k8yZsNubaJWLmIuWT2tr5l0bdMp0TlhP0cwqIED2qM+e0d3xAm6VnJ8yLL2
 N5f3uQ+E=
X-Gm-Gg: AZFdTZetu9NOwJRrgB7/ZZfsSPPz06g6EUz2eZv/TscN2z1V83vWwETkeGi/Nqw1QaL
 Pw7T5UKBXTJprhNmxwFnSC2xRnj2VaLhn2+79OjUgoj2ODdsExWPwGjlREgIFauNKzWPW7uh9eR
 XQfgZtI5+yzkOS0gMDt7J7IK0b+8cl7ynLNGOzMpTxFkDOzKt93pmJRfFD3xQUfe7bm9Scvh18E
 IoTSiWVDNWUX+BmOMP49GlqhYKKntXYUaYQtbkxm1pYS9M/ePhTwU+ObeT7WVA/W2nc3a/GesyR
 m6LMAh4SuKIE3xSzcH5t3W37TUgpVaWFSOSKVTuUyTTr7leUI2v5HagUd8K7gCWe6GnVZcrU660
 JLeQbHr6O6Q2wFfIiiG4FlL968twUsQty6+00ZDWruF2Of5A9LcsANGLqv5c9z39lVTaS3Ew6Xc
 LDELthNvrO7rKOUtUqK/HeopBnkZ1EXMhtvmLqxtPfu8hNesXpgSBWqj5xcdx7X/VP2qaCCwUKB
 lS8pBbYYmWK7Mcy0dpyATOpZQY2cbrobdFP3a5wtZ8c7deOKwG9iPAOPsy0kYMyAnuAUJICjv35
 6BMqBGQwGKWqRRJ/1RK5CLWMdarUdZslO2U2LarGib9nExcy7yj7swrjme8xvK0fItccMJZlN2p
 9NrBSJEc+q5Ivx+awK7lJA0zZ
X-Received: by 2002:a05:690e:4186:b0:67d:a01b:c243 with SMTP id
 956f58d0204a3-6802db100a6mr993090d50.23.1796834171239; 
 Wed, 09 Dec 2026 08:36:11 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802caf3b59sm1535802d50.14.2026.12.09.08.36.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:36:10 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v5 0/2] riscv: Add an FDT fixup for M-IMSIC/M-APLIC on AIA
 systems
Date: Wed, 09 Dec 2026 10:35:55 -0600
Message-Id: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGuDGWsC/43NTW7DIBAF4KtErEvEDMaGrHKPqKoMHhqq+kfgW
 K0i3z2QLNpFXHU1epqZ711ZohgoscPuyiItIYVxyEG97Jg7t8M78dDlzFBgDQCa96FPwb317fS
 Zhw9fl4kLBbaTuhNGK5Y/p0h5cVdPr4+cLvaD3FyocnEOaR7j9712gXL3d8MCHLjCjlrtpWkac
 xxT2s80FCbSMO/d2LPSteBvzTzXMGuEhkRlPdim3tbkPzRZNIGaUHtrlN7Wqh8NhXyuVVmroHV
 eCm9svaGt63oDNqOc2bwBAAA=
X-Change-ID: 20261118-mimsic_maplic_fixup-051bd38d0985
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds an FDT fixup to have S-Mode U-Boot mark the
M-IMSIC/M-APLIC nodes on AIA systems as reserved before passing the DT
to the next stage. This fixup is behind a new Kconfig symbol
(CONFIG_RISCV_AIA_FDT_FIXUP), disabled by default. This symbol is
enabled for the spacemit k3.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v5:
- Add a Kconfig symbol RISCV_AIA_FDT_FIXUP that the fixup is behind
- Enable this symbol for spacemit k3 by default
- Drop E's Reviewed-by because patch has changed a bit
- Link to v4: https://patch.msgid.link/20261203-mimsic_maplic_fixup-v4-1-41acf30f9b68@oss.tenstorrent.com

Changes in v4:
- Mark nodes as reserved instead of disabled
- Added blank lines for readability
- Check if APLIC/IMSIC nodes are enabled before reserving them
- Reorder node disabling blocks so that APLIC-only config is disabled at the end
- Checkpath warning about fdtdec_get_is_enabled() can be ignored as we aren't modifying
the live DT that u-boot is using
- Link to v3: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com

Changes in v3:
- Reword commit title to say M-APLIC/M-IMSIC and drop references to M Mode to avoid any confusion
- Link to v2: https://patch.msgid.link/20261119-mimsic_maplic_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com

Changes in v2:
- Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsic_maplic_fixup
- Drop most references to OpenSBI/Linux in commit message and just use M-mode/s-mode software
- Link to v1: https://patch.msgid.link/20261118-mimsic_maplic_fixup-v1-1-52dea8f39779@oss.tenstorrent.com

---
Anirudh Srinivasan (2):
      riscv: Mark M-IMSIC and M-APLIC nodes as reserved in DT passed to next stage in S mode
      riscv: spacemit: Enable AIA FDT fixups for k3

 arch/riscv/Kconfig         |  9 +++++
 arch/riscv/cpu/k3/Kconfig  |  1 +
 arch/riscv/lib/fdt_fixup.c | 95 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 105 insertions(+)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261118-mimsic_maplic_fixup-051bd38d0985

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

