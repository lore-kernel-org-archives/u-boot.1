Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77F0606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 12:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vIY/a8pi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+HEKRt9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADF3984D47;
	Fri,  4 Dec 2026 12:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfZEm_9stdnh; Fri,  4 Dec 2026 12:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9E8484C98
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796386442;
	b=hYuf3jIx4bBio5GKCQwyUXwi7h9YyKH7whI/saxcU45RLnncA4TWqQOyBgsEk6yCXrPE
	 m9i3BApfXDFFIK5j8bO0uT4rJztvh6Kc0hmascI0T7GpVNgqtKWXBvEV9MwbkBPBsrAVe
	 Y1UePtaOUk4dRQM8HPWgweC7Osgszzt8En1p+cMg+T4/1osnoktLS8BpSifNl6uh5Fp2+
	 5Odg10NGLdubbP4b5627Qx3VX6n/4OjATw3VOK2v1UPjf8ORGxayZ8RVHjZNq2ysezTEZ
	 Xs+U0ijxIHppQ/X8AOtax7xZiAdpkEqYqqebuxyIJX8JDbqGMDXYGV4A7pWoBhDwWMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796386442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KPbeT+5XOi9OeWyOKvU6WKW9catT6QtFMGCEMFJrTXU=;
	b=kbwbXisGx9kQgFmPlsmzDEETU4D4I2XUhkqexc74KfTSbkhQNqPZZuvV5eEOfk4Kxj66
	 /FX4BIKKU5PsDE6clG0ljMlw5YmeLbJ9cw8KgdHOT/HcASwm/N7kuyhcp0v7AXizMUSwG
	 TODH307zqdDSC9B6ApT7pXy9zwn3eCEZMj4kwY4qRssoxQSDMjMq1biMpxvtUVGE05uB4
	 qOhBc4e4xVDp4DWxccgcdQU8T6nOwZOb3X55C4f26Uostpv0wB5DA1Nt7I9Fe32T7O69s
	 sg1Sje1vX3pOZkz7jVW9KD8xz2AvR8pqyPACU/eeMLeVTcu0/B5dPlDYgnGpaViYO+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+HEKRt9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796386442;
	bh=KPbeT+5XOi9OeWyOKvU6WKW9catT6QtFMGCEMFJrTXU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vIY/a8piarQhDCfhBpjQ5iNj4QcrugJ5tKDOKVviqyJiCurKRtA6je8Swztf9g1mD
	 m73naKdYJhz/+nyFyQ7zW54jf6VWIVWUtJz1/0KtoP+JB+w9/mnefmxtmZrmALO3Bp
	 0cpjosVqyer/Q4hC72Altz7sqp5HhUHDLeLN2pMNsPxBr6JLpJ+pJR2wd8L9HHWLuv
	 S9EG9u8ZeLaZVvDi4vZD9+/ciaiQWCUT6zrckDxaWspsqdYQrA75H7cjHFRaGgGL7j
	 ElXqCDCKP6G5S76TXVDMnz8rmrisevyOiEmJvt6eSKKEAql//A8XzKWh4nYwU+XRmN
	 /1hh+OC73wglw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9E8484C98;
	Fri,  4 Dec 2026 12:14:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BAAE5E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B84F484CAC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pNbAbiOrXNRv for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 12:14:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D737984ACD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=S+HEKRt9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D737984ACD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:13:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4F4242AC9;
 Fri,  4 Dec 2026 12:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5F81F0092C;
 Fri,  4 Dec 2026 12:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796386438;
 bh=KPbeT+5XOi9OeWyOKvU6WKW9catT6QtFMGCEMFJrTXU=;
 h=From:To:Cc:Subject:Date;
 b=S+HEKRt9iqwC3VnAFw6nGtyu+wV3W73VDcW/6XxXfh/mASxBn1Gh+rWVVa0ahaNaU
 bP0gTXfUm+SWfLFAsB4uKnU4L9NnKdY19M3YXK0DOMPrjqegsn4rQsF/y54DvOJ8Y0
 4h7HW4c9DlLRuyU4Dcbzl7KFbtGXrjnbzQTCGLFLUSUmNe3nBCU1KV7VgM9R9fXJ7Z
 sJS1gLiLN7iZnPzKe4ON5WnesdDGYZPKc8OUUYMU4Ha/jJWbcjyLI6dFK0egbgC7wU
 MPfcXSc7jLSMe7WxuGYMhJMNNz0ZgRxr9szHVP8rW2ghMKnghzyVWIeOg6aA/E278l
 hQzRg2NCj083g==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Igor Opaniuk
 <igor.opaniuk@oss.qualcomm.com>
Subject: [GIT PULL] Please pull u-boot-dfu-next-20261204 into next
Date: Fri, 04 Dec 2026 13:13:55 +0100
Message-ID: <xhkdbwlpp2qgs.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please find the following PR for next:

Android:
* tests: Fix partial disk image creation

Avb:
* tests: Test the hex persistent value commands
* tests: Test lock/unlock commands on sandbox
* tests: Test preloaded partitions verification

Bootstd:
* Create the bootstd images for a ut test run on its own

Fastboot:
* tests: Test the flashing commands in sandbox

Sandbox:
* tee: Don't truncate strings at first '\0' for persistent values

CI:
* https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2255

Thanks,
Mattijs


The following changes since commit a1ce46a6689641dd83d725edbfc3f5719abf3a94:

  Merge tag 'net-next-20261123' of https://git.u-boot-project.org/u-boot/custodians/u-boot-net into next (2026-11-24 10:45:40 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/u-boot-dfu-next-20261204

for you to fetch changes up to 524feceaf96a06d1a12dada1674541feb27ccc13:

  test: dm: fastboot: test the flashing commands (2026-11-27 15:14:34 +0100)

----------------------------------------------------------------
u-boot-dfu-next-20261204

Android:
* tests: Fix partial disk image creation

Avb:
* tests: Test the hex persistent value commands
* tests: Test lock/unlock commands on sandbox
* tests: Test preloaded partitions verification

Bootstd:
* Create the bootstd images for a ut test run on its own

Fastboot:
* tests: Test the flashing commands in sandbox

Sandbox:
* tee: Don't truncate strings at first '\0' for persistent values

----------------------------------------------------------------
Igor Opaniuk (7):
      tee: sandbox: keep zero bytes in persistent values
      test: avb: test the hex persistent value commands
      test: avb: test the lock and unlock commands
      test: py: android: replace a disk image in one step
      test: py: create the bootstd images for a ut test run on its own
      test: avb: test verification of preloaded partitions
      test: dm: fastboot: test the flashing commands

 MAINTAINERS                                 |   1 +
 configs/sandbox_defconfig                   |   1 +
 drivers/tee/sandbox.c                       |  22 ++++-
 test/boot/Makefile                          |   1 +
 test/boot/avb.c                             | 117 ++++++++++++++++++++++
 test/dm/fastboot.c                          | 146 ++++++++++++++++++++++++++++
 test/py/conftest.py                         |   7 +-
 test/py/tests/test_android/android_image.py |   7 +-
 test/py/tests/test_android/test_avb.py      |  93 ++++++++++++++++++
 test/py/tests/test_ut.py                    |  63 +++++++++++-
 10 files changed, 448 insertions(+), 10 deletions(-)
 create mode 100644 test/boot/avb.c
