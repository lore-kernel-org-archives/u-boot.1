Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B051606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dFxVvtvM;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=t8V8DAeF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A847980BD3;
	Thu, 31 Dec 2026 13:56:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K4vKq_jc5pO5; Thu, 31 Dec 2026 13:56:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B22CD80BBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725371;
	b=QVuOXKXd1pZ+QWimu6Mdc8/kQZFEX90WTgySy9AWIKu3h7T332DI8ZDdWyvRc+KCgCmN
	 Ep+WPpr5vPmN4leFmBldHw30tiLXdWzL66Rz4ZD29AnZNAwEWVI22044DTX3HArWsKD98
	 v8k8rxuRf02WWfMK4exMBt1mgSvFyN0cuZ2P067iELwgfo2/ZrWjl+eiW/FCN7CwBdtJl
	 M+Cq8Ef5iFhzncGzBvBL97I/FHoa5HCXIVX0ixbLtWRowkCOniYHEQijjV8JZsXSHrtrF
	 ubJD4x+ak7+AiJ8HYSDvHGCeTl5DWK/kctQzSP7M8MCsk0NiRfmycuG8i8mDQZWrbbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+6Np2ZkE8kztySb5LeuaKQMv3YIp59BWrtCroD8b4wk=;
	b=dtt2qsM2FixfqHVbO1Qe+BEXpPnJ6kVvsgt2SqCfosj1SnhPv4YakBodZckTncyFyWT2
	 pRQ1UgOaTZ2X/GFG/OFEbpqw9K9W7wSOKO4YVpyPfZalI67FfLRtbNVo1pGBsMX6w/LK3
	 INAVQfk/zTTEVH3vUg5HqhzheVHfmEFhlDrduBzzMTQ5sFwSJLu/b/WxIsRMLaVC38pjo
	 l9AgymvJwBTOBRtFVjaV16qzKx0Ueg7L4fcoE87vxmgBMz+9cx7ukIxlf7p28k+ABvloW
	 H4WJMIU62498YFnsY37rIcVN91mhpNeU5VfwcKETz//A9SEq65Kf9mwut3OsR9IcsAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725371;
	bh=+6Np2ZkE8kztySb5LeuaKQMv3YIp59BWrtCroD8b4wk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dFxVvtvM4NAjK2SDcuPD0HEihjzIDPKKdFTo8ZMEMJEHg5BIUDFuE/wMmam/FUBcB
	 /Vau776lMeBOfEnFHucBfVxTtBqxDUs6Tea/2KWvVXrI4JQlKopnR1olh51dZtcmP3
	 jz7oWU3Kb/z1KVcCLlLx0BBecz58Za4sAQwqTKPSYMAavAf3mUAtYCUmvD7RAper6l
	 vgWFhdoTrJZG9KYFJ2iz2T9jfRSpAtPPtajfzLWdTy6/j4xMRYqtVOuLF+4sFzX2l6
	 m7/hbz+JhdcALaevMYUBHhxZY4TI3KD9hU7rRn6l9OcoFxbbUNt6uobnkWCYxHoLD7
	 TbDUwM/nDPz6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B22CD80BBD;
	Thu, 31 Dec 2026 13:56:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D20863C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:56:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF32960710
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:56:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VObsGgwfO110 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 13:56:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4B42360618
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut+usb@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=t8V8DAeF
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4B42360618
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 13:56:07 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0T4M1c7DzMlcF;
 Thu, 31 Dec 2026 14:56:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725363;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=+6Np2ZkE8kztySb5LeuaKQMv3YIp59BWrtCroD8b4wk=;
 b=t8V8DAeFEZxk3pPiFi2ECt1M8VW1ADfQir8ERXa71CHSKhtJAHl3urSioIq2meeOG4ajyX
 pxeLHWG+oSSwJHQ46Tv1l+CH87TKDEYY5RXRrRvZ/BDkI/RCRtke+SyRWTpXuVJLkV2YYT
 bSYpvmurDWQZsEL8TX5qUJFHrmpYu/6msWiPpzeuveW2DzNdbPXZEECzbOddmKOPj8X31f
 mLBpbqi8w+cGXEHnnCEnCv8GGPspV8WhSwCnry3FiaYzQiqg9cULGt4vwI7HNmPg8Ao3CY
 r1UlMdrE04fAJH/ZoV0WxF2rMQx+EFexgVo1iAqn+dC9hZHX0u9k7P+ZCbZjoQ==
From: Marek Vasut <marek.vasut+usb@mailbox.org>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, Brian Sune <briansune@gmail.com>
Subject: [PULL] u-boot-usb/next
Date: Thu, 31 Dec 2026 14:55:35 +0100
Message-ID: <20261231135551.239840-1-marek.vasut+usb@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: de70a83f0ddcfb2bbe0
X-MBO-RS-META: ip4xr1phy79sb93diy4ayrz4ib94yd87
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit cbc47ab79abe0ae08e19b32f02e17ad92cc9fffb:

  arm64: gic: follow the GIC-600 redistributor power-up sequence (2026-12-30 12:12:16 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-usb.git next

for you to fetch changes up to 9816ba39af7aa7fb24cb9d856b05f1aad7d50ca2:

  usb: onboard-hub: Add WCH-CH334(x) (2026-12-31 01:19:30 +0100)

----------------------------------------------------------------
Brian Sune (1):
      usb: onboard-hub: Add WCH-CH334(x)

 common/usb_onboard_hub.c | 9 +++++++++
 1 file changed, 9 insertions(+)
