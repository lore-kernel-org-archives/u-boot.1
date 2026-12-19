Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C45A606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=usFbyYXE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avXMJNNS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C783741179;
	Sat, 19 Dec 2026 04:55:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2h1Ui7oWJxJk; Sat, 19 Dec 2026 04:55:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DADC84111F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797656141;
	b=NNs6YwQ69sciOhVZssQxpTUutgOFkiyIjRdEPLGFkDVsnGPS8pzzRj4NwewX5MVMPD9C
	 6OmhX46a7ucRBLO3GIHc6fkOD4oNXjCqZGVYb0dq5Cy6CLu1jTHrktEG8TOnYNSnCR5A/
	 JsLRiXx0lFEuBJaOWk2liuFXULTjMOo9bu52LAvZbHFUJGCTzrdxvQbBLEWP5U7yyzpe+
	 C76AkVq8DS0WYUUuNIMEInQtZ+1QvrZll+yhwJzc+Uo4jB/nxqxV7RQCb72+8z0GEErWf
	 m+rgXVxNT1OAFyMz+uWN6KlACH/UyvA0qo90c64psF5jZoSkDfpOknoMSSV9MNR5kkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797656141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=35rUzprpxT2C6nWe6AKFUsF/caBVes0kffYxFeIHpPE=;
	b=H6A+/INOvKSegRV8hEDbZCtOidsdq8+GNgA4QGscVkSzbf1YpkzBwy6Thvbl6P2Cg7rj
	 l1JM2ga1CiYfvDVCq9LUBuf2oZS/Mu0F5EzqT6izvdhG5AvrN10wLAl/pR+i9xPwAmUC0
	 QdBy8iqTMp08V+9Nr4ZfYgaKJxQN93R2jh1TrWxigiKuewqBe4pD+SaipEffV+6wMLpFi
	 NiCATcKmCx5Zi35e9mxQ8t/WxxHxPPQ8YZ3oeIbz+RDavVMoSnbqhCNHKca9Je5UBB7Uk
	 aShcE8FDkXSm8GHNrw+wre1EPqI1f0oU8YppvDoX6ebXb9slADGFKV8lMboaT0a3Y9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797656141;
	bh=35rUzprpxT2C6nWe6AKFUsF/caBVes0kffYxFeIHpPE=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=usFbyYXEvx96F9UIJU6CYhjbEyoMR2RPcI6MrWSNxQMSWGh6EWFPLyUN4Gut3sVAl
	 XgyuGoQ/qWIMl2q8OhtBw047yp6kFRQDPq2nOwNbDeOQ24zU8ih8rMEJbO7+cRaNc7
	 qjljVWGYYbrOJhyP2lkpeS4hw7JjrOds8x57FVcJ/t2jZQ++hAsWxJxui0ME6Y9nT5
	 d+L0b+9ehJjzhKF5vJDEOe8OpDuFnSZghuEr7mI3PaumjNFeaR67AHTqHJRL2SldyG
	 X1/4p/EcpwLPCum1c+KNxo01j0yHGcQJLRot9WyCmS/0VlU851QKHwSi/nTjRd1R0K
	 nk19nm4g/EJAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DADC84111F;
	Sat, 19 Dec 2026 04:55:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C22DD30A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A89F3606C1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0XSwnHRZuzJ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0FB3606BB
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=avXMJNNS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0FB3606BB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D74744199C;
 Sat, 19 Dec 2026 04:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979501F000D9;
 Sat, 19 Dec 2026 04:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797656137;
 bh=35rUzprpxT2C6nWe6AKFUsF/caBVes0kffYxFeIHpPE=;
 h=From:Subject:Date:To:Cc;
 b=avXMJNNSh3lQ+higr6Yp0E/foo8+uZdN//TX1N8V5xZ5L5XrHEz0haXzy15Qq4p6c
 NVQnH+YA9IZBgu3yHNu0V6dBujel5KGWR1dihxz7KGunAQ6u7R6QAy1cKeuUwtum93
 +0WeKg4Po3Qvs9LxjCy3s2icGe9/MtBHvlAlaju8B7WpQZmdp4qbc0osmx6FQFiTch
 ngWvlyKIqwple/5BxWPT4OyGb1+ScsQ8wF2L1vFRBWts0Xxe+/SoQYVxwTK3DUqYFr
 LmmOe42uYqUUJyHn4F/esHqrQmhVCuVZ3prKLxM1MzxTKfaufCL94AN9qF1c8ASfsy
 mAa3w+mxYRRbg==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH v2 0/2] U8500 PL310 cache and no-GRUB workaround
Date: Sat, 19 Dec 2026 05:55:31 +0100
Message-Id: <20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2YMHaUKK+9hWFQYoEFaMgWUE
 O5u5ARu/+L9DSKL4wiF2kB4cdEFD4WiREHVWd8yuhoKBZSS0aSvGCcehhV9wFbmJ76D9FbC7Gu
 82Ftj9DkzJrOQKBiFG/c57EeZKOhcnIKsx2rRv/qPumjUSDnllOa2qsneexbPr1OQFsp9378Og
 /ffwwAAAA==
X-Change-ID: 20261217-stemmy-no-grub-workaround-4a8f6135665a
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U8500 does not need the full GRUB workaround, but it needs to
lock down the PL310 cache.

This way we can keep L1 cache and MMU enabled.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
Changes in v2:
- Lock down the U8500 PL310 and flush the caches at ExitBootServices()
  to fix early Linux boot failures while keeping L1 and the MMU enabled.
- Link to v1: https://patch.msgid.link/20261217-stemmy-no-grub-workaround-v1-1-2929209acd2a@kernel.org

---
Linus Walleij (2):
      configs: stemmy: Disable the ARM32 GRUB workaround
      efi_loader: Lock down the PL310 on U8500 at ExitBootServices()

 configs/stemmy_defconfig      |  1 +
 lib/efi_loader/efi_boottime.c | 13 +++++++++++++
 2 files changed, 14 insertions(+)
---
base-commit: 00dd4c4c380bb1826d1cba5a3fb3d8c93d3d750e
change-id: 20261217-stemmy-no-grub-workaround-4a8f6135665a

Best regards,
--  
Linus Walleij <linusw@kernel.org>

