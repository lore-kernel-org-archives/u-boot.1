Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1E2606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bo43V610;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EKgu75sc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BFAB821F5;
	Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JkakUp5CVcvi; Wed, 16 Dec 2026 13:45:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B863821E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428736;
	b=lvyeCJ1Lk/LnDxzUprBBXn0Rx4KC8Vq9j/E6yNPqd1YcRocoRWi2UHXj3gfr9I3po+lS
	 kgiXBjj4KtLK87E81o7frLvZ3CY5CXBGRDEwCMKjqnOQxkMM651E2bwM6ITv2TkB+f3+x
	 bZBzC3Kcz1AfgeAUuESoqZWgL3RS2Q9CRgJMoO7hrXwnJzBBuUSIpRWcqQrHAp4lOKQ2m
	 huLF7bUY1H4qKiPGnpI9gSCT8QC3x7+1j1halbRd9G3czDFfqzU4ov0zza+TGk+xuztEC
	 8t9AMe81t/qhyNvz/2w3DnIFf5PanOp+2gJCXhxN9egkYkSnB2xUEx4CTJzBbhpWP+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SvIHmVMbW+uN0MyN+JF77twqyjGRXG90aFEbj4FhLxk=;
	b=KSCiG446LW98lsCIc7yhy6d7gogP4mcZKdpim4lFnXS96lqCrG6Q8TSsMLX4/IbtNCNP
	 T+J1uSSI5jsm4XiwMtH+dwjH+Bskax8ZsMMdBJGYzaw+16Et9mmEKNQtsZHseI2quZIyP
	 fUELTt8DT4RTF9HmjYK+r622Yi1omDZ5hdHgKWjjpFSJximfe/hpWsWLaDiB2JQLx91U/
	 GVCcRoU8MbEIZX856spEXP7DhJZMskdOgT3abrGGRKG6QvSM6Nc6dfA9l4AET8VLb75pc
	 hqxT6RVXLcAWpr4ynUNw/hAdC9vZLf4bETp5bN1etXjpeIpiM4X89q4vIkoI2f3dXRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EKgu75sc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428736;
	bh=SvIHmVMbW+uN0MyN+JF77twqyjGRXG90aFEbj4FhLxk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bo43V610EKBsLHhkMMJj7fHZ6SF4zmty3mASxwr/UbkBcMh+Hv7Fx8x1HohB1YxBv
	 EWp/aWTeIVkpKSIwKrFZ8/1B4Kz1n95n0vmFsyubPK1Tr3iAPXb1iZ+jBfqvZG8NJh
	 Rla3CHr9QGnNQ3J9pGCUY4xYNeVWLRE9zTwyNFqiIfT2eVLN1opcs8qrkYjnEMEaH9
	 fZrb5f7aF8mNw8pWtT14D65Kqig1bskbwn5i8gKfZpJzRdPdXrYn+ei6UvX7G5m3ty
	 i9l/mNzDAvPxPAvcUS+D7xUlEsgwcOohO7gSx18uKwPcKVRJxkxFkoClqUJxQr50dk
	 BNe3NmZhUnZVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B863821E2;
	Wed, 16 Dec 2026 13:45:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B2247111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A36F8821EF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tsoHSM_T8GG5 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:45:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C2B6821A1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=vincent.stehle@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=EKgu75sc
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2C2B6821A1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:32 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A47A0143D;
 Wed, 16 Dec 2026 05:45:29 -0800 (PST)
Received: from [127.0.1.1] (X72Y076X74-2.nice.arm.com [10.34.84.47])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 701FE3F632;
 Wed, 16 Dec 2026 05:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797428732; bh=/Ukn0b7yQODQ9T2UDBoLHbUxvvAm8dpaiQXblam5cYI=;
 h=From:Subject:Date:To:Cc:From;
 b=EKgu75scq9e9vth+MMawPH2WvrAr2zk8LX17yR2vlGC6nMPsgEjcnDPr4YPbXEXLd
 9Tbz9OHdXVOIbKOYkv6h2srM9JxbVZBO4FDTz0DktSql+pELFRVAjd6STnIo7rvLG0
 htJFUCxlhDrxt2ZeRR5ohzjWrWtuHwb9ufiqOugs=
From: =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Subject: [PATCH 0/2] efi: prevent and reproduce divide-by-zero
Date: Wed, 16 Dec 2026 14:45:26 +0100
Message-Id: <20261216-svam-v1-0-b8e61f600208@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eKyxFxdMzMDUzMzY+MUoxRDJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAEzNpa1oAAAA
X-Change-ID: 20261215-svam-66056633d2d1
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1219;
 i=vincent.stehle@arm.com; h=from:subject:message-id;
 bh=/Ukn0b7yQODQ9T2UDBoLHbUxvvAm8dpaiQXblam5cYI=;
 b=owEBbQGS/pANAwAKActJ+FZ2owaUAcsmYgBrIpX78EY6RYMLWITEkrzjqjV5OCIlk1jgMFBhq
 Hu+FbUKXNSJATMEAAEKAB0WIQTXYBSgjlpQEXB4KmzLSfhWdqMGlAUCayKV+wAKCRDLSfhWdqMG
 lFtBCACMBtuuBdKRmQ4zzXQvX/CPExlcmKAj6Vrc4nIve9FX+G8SB+dB6BZcowx/iWss/6nREjm
 UJrPaaFSAc8wAMemyXgkxuJC5w4DpqGk9q+nimX9Z8aDo5/hiL83i9vFeQCn373axIoaQELFVjr
 nSpUqbcRINpBKngPmY1PU/8Nh0aAXTn3oKnz4EcoDTdkt5hxCQaiCC7FzUorWfSwg5NZ6+NJEun
 oDGm/e8bLhp61eX5OV/EY1Hv6NY6GE61+A/UT4TDU+BR3upJNwCal24ta6mbPU4BAOmqgXJxHt3
 9HYqo37EDn5VjkhCS+B0YqF/g2tyfCj4KcNoU8M8yi4taVj0
X-Developer-Key: i=vincent.stehle@arm.com; a=openpgp;
 fpr=D76014A08E5A501170782A6CCB49F85676A30694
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This couple of patches does the following:
- Prevent a potential divide-by-zero in SetVirtualAddressMap().
- Enhance the associated selftest to reproduce the condition.

A divide-by-zero is undefined in C; while the code as it is works fine in
practice on 64-bit Arm, where the later checks in the
SetVirtualAddressMap() function simply return the expected error, this is
not the case on x86_64 when compiled with CONFIG_CC_OPTIMIZE_FOR_DEBUG=y
(-Og), which raises an exception.

It is possible to verify on the sandbox in the same way for all
architectures; details are in the commit message of the second patch.

Signed-off-by: Vincent Stehlé <vincent.stehle@arm.com>
---
Vincent Stehlé (2):
      efi_loader: prevent divide-by-zero in SetVirtualAddressMap()
      efi_selftest: reproduce divide-by-zero condition in SetVirtualAddressMap()

 lib/efi_loader/efi_runtime.c                            | 4 ++--
 lib/efi_selftest/efi_selftest_set_virtual_address_map.c | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)
---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261215-svam-66056633d2d1

Best regards,
--  
Vincent Stehlé <vincent.stehle@arm.com>

