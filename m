Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6F6606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gHN145oy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIPBxo3t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58A5760BB9;
	Thu, 17 Dec 2026 22:25:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id srfJDuFM8RcH; Thu, 17 Dec 2026 22:25:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B69760B97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546348;
	b=myVEdMXbb0bpnyXDZk3DA+m4uRNh1Hzm1iiT3ZK9vlwBk9YJ496nqQUwBaapLCgiUuAJ
	 RD8UueSyZUOypULK3v3jG+Lss5X4mhc6vNpvffttHJXh/ELBWzwOjZAsKffXWzOANMmXw
	 6tq995WoQNHxivrL5+Td2SEILx5ejXZj5LiXkcJTX6kSPn6XT0miBJpI7SclrsF5DkQwa
	 nwZ7deQZn2E4xZD8jkFmmx8e+nxkHMCqTv1/BLTUXT5V8ITLVozJtbnuIcQfqgD5VKiC8
	 c7nh0TZv+LtSMousfiww6zusG7x2FejASUv8fgaFuHfzfwfi305bCQthnpOFyu2rKtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qmkKkAgpPWN+uVTa2iSU1UHLlXjkO2qfWm5dVKypMDM=;
	b=nRBzy24nHrtjFQoJufBibeEr/Mtl9NIyk9pOj9gZmoVFjN+hahfhxoU2EGna9QHMW0rB
	 Pwiy6k5+eGtBh4ZlX+icgKE8SEWXeXvmWX1kVZLJYWLI3OnQHyXBtM27A4kt/ce4mtwYR
	 LOsMjovyQO0Ys/5NAeu1XLuKyuuSYqhqjfNOWfUqZ5i4Afo+aRltZM65qqfQZqeG7/Ee4
	 F4PBieZK4SO5WUolfVVVUYAk0ch0VRjRx6DG86ADC38MhdiRhGRnRQZAlF2fUGsMeAoM2
	 72oWREJSwSbb4dkeQviy2myUnIoNlAu5i2NnEjc+v1+VlFHmVIWKXZpcK4u3zL+NinA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546348;
	bh=qmkKkAgpPWN+uVTa2iSU1UHLlXjkO2qfWm5dVKypMDM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gHN145oyUTxTAxWT0BbFOHVivUrUgaeVtdbJNPesTKB2l37yLuOFcl35jCfFGhSWd
	 oWYNxPWM1iC15AXwCH8wsuGmcLTGvp/be474Ib7K9Z/9HCsN0utqBs+HxM2f79+7Tl
	 6XBnLtOEZjGNuhrtNqUQrYDkXH6UcuFUlaGyr7KZp5+FI5ClUhcJqySTHdmeQZ7m1c
	 wTw2tqdpmka2unIARWECJbJlQU0vawmQqklUH0DoNAbR4D1h9VDMP72v+inSgLvI7O
	 dAlx98XJ15WrEsstnrQR1vSvh/173QRjS23fQ2r7yly+EtVM+PkK4BI9Kp0rBLp6je
	 dGLONYeMh/l2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B69760B97;
	Thu, 17 Dec 2026 22:25:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BC30F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3255F82250
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EffQhdUk1Clw for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:25:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33A5181F63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=yIPBxo3t
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com
 [IPv6:2607:f8b0:4864:20::729])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 33A5181F63
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:43 +0000 (UTC)
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-930c0f9c1b1so160811285a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546343; x=1798151143;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qmkKkAgpPWN+uVTa2iSU1UHLlXjkO2qfWm5dVKypMDM=;
 b=yIPBxo3tYP29XqlXX3mOTBBA8kCWUdOKpqpmjJMXpkQ3u4DMbJYsWPVTYfL3ALPFgL
 hgJU111CrLhL11+PbEoH6UokvuAw9Fi1BKRI4srA6Xv00WM62YT3AHo6vv/VyInSNAY3
 paKcw1WVCnYu1A4maC2Qdulvslcm4GTo6WZPnd4tZrD1u9IAEi31ZLY9pmAXs6yftR3a
 Ec2GmZ3qm9x0sg4rV9udk2l0IKKJstpdmCdU9mzZmGfAd2pGH6au9UiWzmttZ4C2EUp6
 dFC2YnvxedMesVxozJWVGhazuNSF4Q6Clgc1J9u//aJ1SbwwjK34W8LAbS+1/wTZh9QU
 WMMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546343; x=1798151143;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qmkKkAgpPWN+uVTa2iSU1UHLlXjkO2qfWm5dVKypMDM=;
 b=bCk4he81KUwwXheJPD4RJMS4sF+HiFtUbPhuF5fvdvzYt0SeIreCM1H+jCdIcMbskb
 QR6pMoVYursMRbEYqybIOgTN3lLeWZXkaQCibb2ogxCNpblqy7id/uXaFrT1fbXT9RXg
 m66251Q9fn5s+FBVkYrsNJkX0v0Hhz/sYBfL39C/kFoan88Api6pmprPVPt1ZkCper/i
 pqpjONHnQdr393hz17wjtivO1AgPicxJiOfhbWMP9KJvIZzMfbmaX1vjqpk1Ee/4kf5u
 NvsYWU2s7TmZ0XdmNqcKNzVQMAx7y/pFjRLwAN0XgRzaIjVwRpqjWTMZAHoP/fKirxFR
 AQQQ==
X-Gm-Message-State: AB4q+uHwlUcM0q3IWEBbOIR9ieaeZe11ZY6ipNE51jTbhKGli7j7yeEq
 cL53UdLmlNsAEPMj+xjuU2l9tfmcd73uBVI2E3q1UAJSn1pavktKuyUujbvAsw==
X-Gm-Gg: AZFdTZeIyLcG+L42qxLswp1/kclKAieTm452YAjyz7w4wMx8/crIafAjEaX7bfwgxz0
 8THi/ZWlOy3KBA5LACLswab0UNJt8qRmtgEqN5JvxgG/u1c7bAEuiXrjfyvpFsny3RKZTDJ/w6E
 1I8qYf4Sz3i1tBm039ZRTDySx00NcWX4FkCnpN2iOHD3y25OWEs1K2BaZeVQaLoA5pGtBpULaj4
 osFpGJkDwqAZxJZWpCS5lHNxlAoV6nO/ciz5z0aDkot+o8jGrBCK2ivYbl2cexttUQVUaONEJK1
 xLn9xx6kNCs0+3m7slpZ9qbEBYSCo0r+a1n/fPEqu87nZzj9fmiPH0+LqgFb6Wy+WQJ9mxoApgN
 dCHObwOe3uqiWa5hWc9xk0F+yBOcydfmQHHGZgfP+39gm0y7UWoF7nLA0EFNf12koPzRebBhiUK
 9Swi9q3okynSVg/LXTKshj/dV/HJajSgZhSl5fLWCNlXPoj7udY4PPa7keYohLSzEQbuKk0stfo
 vzTzRMLboaXgCw4zdmCTSfeuowaUdWzC0oTG1HM+B1jDiQMAYQ/5N0KONSMVJJ+HqVZWx20UMeV
 nfl2T6ymH2rT1akhgXbVxmu9FbFY2pm/w0SvVkjzLcLdgNORdqNs/eUc/aV4HyJ8HsgBiw==
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id
 af79cd13be357-94f1384a074mr588496885a.67.1797546342368; 
 Thu, 17 Dec 2026 14:25:42 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:25:42 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>
Subject: [PATCH 00/25] Update MbedTLS to v4.1 LTS and migrate to PSA Crypto
Date: Thu, 17 Dec 2026 17:23:57 -0500
Message-Id: <20261217222424.834621-1-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates U-Boot from MbedTLS v3.6.0 to v4.1.2 and moves
the hash and ECDSA shims to the public PSA Crypto APIs. As with
MbedTLS v3.6, we stick with an LTS release to benefit from long-term
maintenance and security updates.

How to apply this series
------------------------

The subtree update is too large to send to the list. Please apply
the patches in three steps, starting from U-Boot commit 496cb67596c.

1. Apply patch 01/25. It sets aside the local changes to MbedTLS
   v3.6.0 so the subtree update can be applied cleanly.

2. Before applying patch 02/25, follow the prerequisite instructions
   in its commit message. Run tools/update-subtree.sh to pull the
   mbedtls-4.1.2 tag, then import TF-PSA-Crypto and the pre-generated
   files from the official release tarball and amend the merge.

3. Apply patches 02/25 through 25/25. Please apply the full series
   before building a configuration that enables MbedTLS.

The Git tag lacks the pre-generated files needed by U-Boot. Importing
them at update time keeps the MbedTLS framework and its Python build
dependencies out of the normal U-Boot build.

Changes in U-Boot
-----------------

Patches 02-08 split the MbedTLS and TF-PSA-Crypto configurations,
select the include paths for each boot phase and provide an external
random number generator through DM RNG. They also keep the alternate
hash implementation available with MBEDTLS_LIB_HASHING_ALT.

Patches 09-12 convert the digest, HMAC, HKDF and ECDSA shims to PSA
Crypto. TF-PSA-Crypto dropped P-192 and P-224. The software ECDSA
verifier now returns -EOPNOTSUPP for these key sizes. The FIT key
parser already limits ECDSA to P-256, P-384 and P-521.

Patches 13-21 port the local PKCS#7 changes needed by EFI Secure
Boot and adapt the RSA, X.509 and PKCS#7 code to MbedTLS 4. The
original MbedTLS pull request [1] covers Authenticode content,
PKCS#9 authenticated attributes and multiple certificates in
SignedData.

Patches 22-24 update the lwIP TLS code and the way wget loads a CA
certificate. Patch 25 adds tests for multipart hashing, recovery
after a hash operation fails and malformed PKCS#7 input.

Size comparison
---------------

I built qemu_arm64 and sandbox with CONFIG_MBEDTLS_LIB=y and
CONFIG_MBEDTLS_LIB_CRYPTO=y on both revisions.

The table shows Buildman's 'all' total for U-Boot in bytes, including
text, read-only data, writable data and BSS.

Board            v3.6.0      v4.1.2     Delta    Change
qemu_arm64      1508031     1516394     +8363    +0.55%
sandbox         5216492     5214996     -1496    -0.03%

Testing
-------

All CI tests passed at [2].

EFI Secure Boot was also tested manually on QEMU arm64.
After enrolling PK, KEK, db and dbx from the U-Boot console,
a signed EFI application was successfully authenticated and
booted, while an unsigned application was rejected as expected.

[1] https://github.com/Mbed-TLS/mbedtls/pull/9001
[2] https://git.u-boot-project.org/u-boot/custodians/raymo200915/u-boot-mbedtls/-/pipelines/2521

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>

Raymond Mao (25):
  mbedtls: Set aside the local 3.6 changes before updating to 4.1
  mbedtls: Split the TLS and TF-PSA-Crypto configurations
  kbuild: Select MbedTLS include paths per boot phase
  mbedtls: Provide the PSA external RNG through DM RNG
  mbedtls: Adapt the alternate hash headers to TF-PSA-Crypto
  mbedtls: Build the PSA core and selected crypto drivers
  mbedtls/external: Avoid libgcc byte swaps on RISC-V without Zbb
  arm64: Require native hash contexts for SHA-1 and SHA-256 CE
  mbedtls: Use multipart PSA operations for the digest shims
  mbedtls: Use PSA MAC and key derivation for SHA-256
  ecdsa: Verify raw ECDSA signatures with PSA Crypto
  ecdsa: Handle removal of P-192 and P-224 in TF-PSA-Crypto
  mbedtls/external: Restore Authenticode content parsing
  mbedtls/external: Retain PKCS#9 authenticated attributes
  mbedtls/external: Decode multiple certificates in SignedData
  mbedtls/external: Expect successful parsing of a certificate set
  mbedtls/external: Expose the certificate fields used by EFI
  mbedtls: Check the PSA key type before public key verification
  mbedtls: Read RSA parameters from the exported public key
  mbedtls: Adapt the X.509 certificate parser to MbedTLS 4
  mbedtls: Adapt PKCS#7 parsing and drop private access
  net: lwip: Use PSA initialization and RNG for TLS
  cmd: lwip: Initialize PSA before loading a CA certificate
  cmd: lwip: map the CA certificate address before parsing
  test: lib: exercise PSA hash recovery and malformed PKCS#7 input

-- 
2.25.1

