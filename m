Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E5B606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xMq9XrSr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ei8+ZGJx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B7486072B;
	Sun, 20 Dec 2026 16:50:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8lkRNKs0tc93; Sun, 20 Dec 2026 16:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73DF1606BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785430;
	b=IxxXvNJSiFMzosIcWKv58gErL6kg7xrMUK+IqQ9x/qssHpZAcjXWdU5zuZVRi+UDpkTb
	 oxWDO5EVK9CN+zWmB7/jk3D2a9wbcv7YvLVVIG3xLZe78LomXXIwQTmgTFN4A0aZ5bhN8
	 1Cl47S6kgEKxxam2xt2xljZfEnj2ROWxzSWhjrAJur6PUJzeO3QwVF8qY6Nu2EyLJXbuf
	 AJ6lDsxhxMFu0i0lNpfhhm2xACBsnMf7YdHIvW4Q8nqKh7Al5eE1UHc/Rxf/+ZuIjKXX4
	 crep/BRgkAlSPPKagP1Qg6RH9jNwKj+wsnxITTBUOKhMd3dYd5xmCxylJBURN+0IaYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XdvMQDOC63vDiuCry/rWDl50EVBXerIzBIfvfOSvZeQ=;
	b=VZcBl+VsbimtjvV2r6Th1c1yo2mLUUMen70IPc4BxJXc5kGvC3pi5QInUrD5gyoSMHLi
	 AXCy34gPhWVx4j/HayeBjKc4WQDVXf0f3J3szHwZ6nOxvCu7PhLdxtLzdTmAVr4uw0AKI
	 cS1S4yw852mkAaMKFzOGSwKKdIFcyUVhBNim4yUavUcTDto0IqzOOvD+xy9yhm5TTj/Fs
	 v/itFh9Dmo08/u4xj9W3h08rW9cMuowg+Qd5sH03h1Uhbx+zg/3jvWPKajjdu6nOMI9j/
	 M48EZiVnhmneUBzo6WllWofAA+yPh8e15rr58ZMUoTRiKUCVUAl0Ng7gJHptqwiBNzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785430;
	bh=XdvMQDOC63vDiuCry/rWDl50EVBXerIzBIfvfOSvZeQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xMq9XrSrAW6KHX0D4RGlhT6Aw4pCDkSaiqVkThJ7iXI03v6JTAdkmKEMw4I6q73is
	 Pa7gRTLZNFjQ7UESDZP/G6hFNCpUv5lNBqPiNCO6f1nmkFJxJGpYDVUMb2Sx1vQN85
	 VK8ONXNDnT2gH97StIWSvRq3LuAshLbKSki/2reuwoK9FjGOQ1OUdnPSEsfK1GJUQZ
	 XFszdDECj5bH9cozkw3AHPlWgmg0Rd6rO7178vodhvcfZ8qBmy3LdgiF+n3UD4xgc5
	 i+TmVc9+sW8s1E6EgNoqJJ2nZjjW3pJw36ImIuUaku/OfvC4YU5emVq94R16jHwdvo
	 3081ISZCX6mJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73DF1606BB;
	Sun, 20 Dec 2026 16:50:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FB05D32
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 51D07405F9
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AxvGKkzoDnvQ for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 11:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6536B405F4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22f; helo=mail-lj1-x22f.google.com;
 envelope-from=illania22@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ei8+ZGJx
Received: from mail-lj1-x22f.google.com (mail-lj1-x22f.google.com
 [IPv6:2a00:1450:4864:20::22f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6536B405F4
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 11:43:17 +0000 (UTC)
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-3b008db1662so23276871fa.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 03:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797766996; x=1798371796;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XdvMQDOC63vDiuCry/rWDl50EVBXerIzBIfvfOSvZeQ=;
 b=Ei8+ZGJxEwefIxFtAQYdATmJiuvARPLitVGiHaNkrcaXqh44cFCZWgHRVMgWyogMgH
 zgZZI/rZuGFL9bTNKlHO9T9nWR3b/NhxWHeysIT3b6rf6pBwgDhrHMEc0ts7F2uutq+N
 b7o5cDTkVoUWQUjGsseZXWNuJQRrdIBp9d9PvBQQtw9sTCLRc4zrklrzCz/VEoMBEsnG
 YIsx9zWU6eonUyOxdspd4J56rvR2sbjWHPbQ9QT1D9kb4tsi9B/OqUYL8/6OnRofMz+n
 xqR6m55R45QgKCymX9RVG1vuAJLaYF3o0pnvg+WP/LIN0aA1Zj1hN85q2VBCI7x7FCCf
 H65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797766996; x=1798371796;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XdvMQDOC63vDiuCry/rWDl50EVBXerIzBIfvfOSvZeQ=;
 b=2NIGcqGYZX+7008MYHmtDwKJnKkn7hEz7lAQz8dYfO4RoD4fTQ4U81vD8DQsUKEmO6
 XIw3RrGncGqFVDDAn6fiTk4bRBlWd4y2giyRkdS5tePoTm7In+THbs0CxYhSOYtCZj9S
 3XTlqEPO9//s7714dUaQamxYaa55JtUqdq9rr1tDwlpSVYKJm94Y6LMwJbpM67jDLZlj
 j8/SVURQA6kt37vmc+HeJUpSiu7wJQj26ctHqxjpHYlqMmGcaCkw6NronGZepBOuRpej
 k9kDXnCzG2B9tfP3eoApRekUCZ59B7wLi6YViaRlNvXEIQnpR96gGlwkIJ3czvRMk8QM
 dqfg==
X-Gm-Message-State: AB4q+uEjpP4kULa+kNtkZtjLFonA0SmbjPqsn9BwCLuhAptV7mdK1+vP
 Z1Ug5KZIB2HJkvmjxsvynYaruP8ue8RqZupF8uHPToOf8ydrael1MMvcv0TEv/hbMNw=
X-Gm-Gg: AZFdTZdWoy/6wgXKmKjyE/JvIoR8g79+aV4QpZxLZIVOyZd3/ApEbQarFzh5RFYtsWT
 oYr/0Hzrg02861799ihJpbWVtm+jB7kVf5WzKNQeDN5UQBkj99eaQw7iDb3UeuExAmJ02kR6Izn
 +jYQ9+YuSWvbFXywDrLJFSlIkcNp2/3DMlLU0y+4rvoBAanSCK31xiletDJdLTsutl5YMV0tNVj
 XAlumxFxppfLHjCWDgYU1UX5APIIhycn4m34g129hwCf53/qoebo3UPK/xelBVP7WJ5Cr64oGeU
 xD1pTYmwgozBIyERCBvYD0vtrGEMp2B6MfAA6X4DXmzq6JRyjWDj72q78oL0kQuH7OhiAYafTNS
 SihBd24MfyxQyq+6111C83FxHGck12Z9E2WnoLhwsJ5+shL27xtsiBjq903bvhKPIh7wPGQOJ4c
 7CniMr9ZK1D+SA4XNwcoyioN1luzwxnfePEw3HDWq+pogqyiqtKz4uqO7q4DC43aFSk0x/Dn3oF
 pZyF3Rb35+2bypkZbUGOONMaDCKei8n3Evc3O8OgOZNq87ljsfLEqHwa2NWU3Z+WZH/X3GRVekE
 Frw2L9Zem8nAMqYugT05PyJg5FhMQBc=
X-Received: by 2002:a2e:bcc3:0:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3be71d1eab4mr8234511fa.4.1797766995505; 
 Sun, 20 Dec 2026 03:43:15 -0800 (PST)
Received: from illania.lan ([2a09:87c0:13:122b::29b])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4ada2e91sm11405041fa.12.2026.12.20.03.43.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:43:15 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, michal.simek@amd.com,
 dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com,
 jbx6244@gmail.com, aford173@gmail.com, Illia Novikov <illania22@gmail.com>
Subject: [PATCH 2/3] arm: dts: zynq: bitmain-antminer-s9: enable NAND for SPL
Date: Sun, 20 Dec 2026 11:42:36 +0000
Message-ID: <20261220114237.267034-3-illania22@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220114237.267034-1-illania22@gmail.com>
References: <20261220114237.267034-1-illania22@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mark the NAND and SMCC nodes with bootph-all.

Signed-off-by: Illia Novikov <illania22@gmail.com>
Tested-by: Illia Novikov <illania22@gmail.com>
---
 arch/arm/dts/bitmain-antminer-s9.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/dts/bitmain-antminer-s9.dts b/arch/arm/dts/bitmain-antminer-s9.dts
index f5ad95a276b..989fa1c3515 100644
--- a/arch/arm/dts/bitmain-antminer-s9.dts
+++ b/arch/arm/dts/bitmain-antminer-s9.dts
@@ -51,6 +51,7 @@
 };
 
 &nfc0 {
+	bootph-all;
 	status = "okay";
 	#address-cells = <1>;
 	#size-cells = <0>;
@@ -60,6 +61,7 @@
 };
 
 &smcc {
+	bootph-all;
 	status = "okay";
 };
 
-- 
2.56.1

