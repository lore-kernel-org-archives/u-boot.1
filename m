Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73AB606A330
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GVOVsUQ2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXtinfh7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F2DA40B79;
	Thu, 10 Dec 2026 02:06:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2hYOWNPh66DA; Thu, 10 Dec 2026 02:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BEB440B8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868371;
	b=VjszgZavmZf1t5qTK7WCuKofzkAwtJcHDMObDMZzrv8VLgSHVqvsfvLwe3wGJtiDMoOc
	 Q7QFGvcCoSZfGbw6PloAbI0IjfiVV4jYwo9xjuOlocfPOgsNnruYAxGI1LuOoe0EmUQir
	 U7TGEsmI/QZF+K5L1lZoI2uO/4H6sVxn+mQzPlenwmqPPtJU35w9kuyMaKInLYA93FD6F
	 zShjj8XqpdwA8LeIOggHJaktaV5GZ7lFYSvPOiOTOOMl2hnxnvNA87zvbXIVIXJDEEDG7
	 loKdGSeikdKjUGJQ0awV2W2HAS14c9X9E0wFeBqzHc0tw55IWzfYlUETHZxp3Wcnn9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6TElhZ8YrmxWGVrYS8/HOGb+63RpujXagX1WucmXbGE=;
	b=dR26LKNgw0s/VMUCdCDZs+7mCcCmg4qUbVPwargLnqUNMBLY7aVA1uTvC8C84Eom62Kt
	 +QcdI2XincqInsrkUzw5rv5Zkxp8yjgYHQoUYl3DvrEnfoprYA5BXClUkllZrIUqU3Nwb
	 tvOz9c2o8pdPZFvPGLG3ck7eWKtu4f8Xcm55iHTdH5L8Jzw0+uGuSruSRbZHqMk8Yb9E1
	 hdIH9MK++ZPAYnLsi9ksg5TL1tVfKzrOHHB1l/houQ6oC3qTc32xLn9tSCpMMWdg7GKXk
	 sT0KinAZOT7sPYxrWP2hAvnvAREzntVoC3i9aHtoahA+UOf/TmL7zlMgJLoAlbZnbYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868371;
	bh=6TElhZ8YrmxWGVrYS8/HOGb+63RpujXagX1WucmXbGE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GVOVsUQ27T72KAPbD503HMFA7/BrfLMVLnXTwGG402Lgxmhq9VTwrMteTeDuXeO1V
	 6q/+0M2ZN6PZrDXwJoHU5jsTj6RwXRUpu4fvDnIT7sRD23tTL48RJES7uz/FlI/xCg
	 KPDgPGyW5MOlpkOemLudYM1pwNAgBbxK8+/5ToUz6czvlcpTZHxQ3pQBkmOOe5XxA8
	 xdSxrJT8J1KPtLZWR9WuO+AAZ5xd30M7c9HReipINZPbGOCanZJWikrVdkQNpN3vNe
	 K0ulxjfCAhxn8X+mL8Cu7dGyAV3NO2YjAXhZHsGMLBru2Jfq5cJPCdhsCrMt43DKRI
	 ff3c9AgV3DS3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BEB440B8A;
	Thu, 10 Dec 2026 02:06:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 747ED2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6636B400F3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mjj6EzNH998N for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 80946400B4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NXtinfh7
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 80946400B4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:23 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so1227455f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796868021; x=1797472821;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6TElhZ8YrmxWGVrYS8/HOGb+63RpujXagX1WucmXbGE=;
 b=NXtinfh75hHC3FaV7y8c5yrmHzNNHr3BP7LJGgsVqcdcamW2zghbqC8Tfu8fBEScPQ
 LVYpIbLb388Q4UOGgVHPmjaqdH9PYZNo+BvWJa8I0ENL7d3HrjNfbo4zUlQTyIVrLR6V
 Rnvvrn29I3PrXT+MzW7dXy/Iq9R6NWXy6eK3dNG9CH3wO0vX1UE8Irzemjvo/rfxCmaZ
 u8DzBTSjNBLdg74I1jJ6g6seCx2ZXRW6C78eh1aYKY+enqClwnaDREGcViQEhZ63P7NQ
 kSO6U2ow0EUyKSXJSTlQ1UAhN/Ay28pkXYa/Yovih0g+XQJLxTBsC/6GyJj9wsrg60kg
 RvNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868021; x=1797472821;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6TElhZ8YrmxWGVrYS8/HOGb+63RpujXagX1WucmXbGE=;
 b=f0FVqVnaBPikAqncr0r9YDOF5Pz0KA04o/nZ99MFom4rMhb5x/BFaih53jukwsJ7NK
 6i+dqiJ+U7lz5Y7tCuDTR8TFGazKUK2B+d6TxWwilUttzk3QnQ+T8xm0Q0SIC7efFMuy
 sS8VD4vryEoWPGB5EudHlOxgqmV/MkpkI4vpfKabq3YTNF1pgG2hLk4N1SL9vnjJ1FT3
 ImbEPkwiDJCYYcRnRpFWV/k9jxrXTgtoYXO4HgfHyA/SrY4HEQ4FdqsCz9sVV9U7La9L
 88KyopDFF3XZm4mpK7+/MsBpl0Yqz9/CmWmZacFRxwTW1C8aCN21R0dMU0wisXDEhHJ1
 dBZw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqNTvZ566+K0N97iFT0MOplqKVZY7Do3R9bxogIT6jTLV2VZ3EyQudXjJJH7dtQ1v5MqSyjvw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGm63B+Sg7uGGqbVT0kkHcJYb4dXId1Fk+VEaa2nYZpiFqfUnUX
 n1hXgqmFCZTwQhYAbq9IPlb2HWCObLlRPxMqYa2J5J/9VXuV7py51kVp
X-Gm-Gg: AZFdTZe9Hkm+RqS88jHN9Mr7/+p3kc5lOBAURNma2Elml1EjJMtgfdzo8lAE2hlqv+b
 CRIbaZ/eJFfBRpqwhe4efvuZhNSIccI6YaaEnpwDNNyVsY4GGjYNWSZBrZkrZbizhNSfqOGSfkt
 VgaiBQGscdC/YXKW+pd0aMm6GGJkcXeax7vVAHlmy9+lVOO9tQLm4vbz+CHa+cvu8UMQAyMH9YL
 94om+bG7c9D2h0Vn1f1i4vCUeCXCD9Ni7m+LZ6YxvlIsdsHayLOpiPLX8z/yTWsqaJNoNgrR7gx
 ywXUcE4YTF6kLL5YCiCxcqC3yD+8hpfqAHRDTOdKCuCimjgyWBjP2yB5fYcOVTwyJKTMSVMeInd
 /zpJbwT8qGSbLteWNjUmRE0v7UseDLwef++msijMFQ5tcePdvW9HVKwKdbf1kw/x/nnf9SuMRsC
 NmUZ7MpNHg2h7y7Ym0WYe8tYYLEeYKKp3EzCxolr3ySdw8Pnl73hM/8h59In0VihU9765ShEj1p
 wDii0yfEQ5QYbY9zUvnld/PhFfPgsFNImPVQdqVzfe4TirnfjkyecNP54tMq8nArd5TfpRq5HAw
 GcjHfILzuDo8TQ0lrLj86cGk7DDSi7nAaHZfeRa3qpDscu1j0NKPtw==
X-Received: by 2002:a05:6000:1acb:b0:4aa:bcd2:c3ff with SMTP id
 ffacd0b85a97d-4e0496ec102mr8472183f8f.31.1796868021231; 
 Wed, 09 Dec 2026 18:00:21 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167be0598sm3994172f8f.3.2026.12.09.18.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:00:20 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH 0/3] rockchip: rk3128: Fix MMC clocks, add USB2 PHY support
Date: Thu, 10 Dec 2026 02:00:06 +0000
Message-ID: <20261210020009.323501-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These make MMC and USB gadget mode work on RK3128/RK3126 boards.

Tested on an RK3126C board with fastboot over USB OTG and block reads
from eMMC and microSD. Both MMC controllers still need fifo-mode there:
IDMAC transfers time out, which this series does not address.
The first SD card initialization after power-up sometimes fails with
-110 and succeeds on retry.

Pablo Mazzini (3):
  clk: rockchip: rk3128: Handle the MMC card clocks
  rockchip: rk3128: Bind GRF child nodes
  phy: rockchip-inno-usb2: Add support for RK3128

 arch/arm/mach-rockchip/rk3128/syscon_rk3128.c |  1 +
 drivers/clk/rockchip/clk_rk3128.c             |  3 +++
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c | 20 +++++++++++++++++++
 3 files changed, 24 insertions(+)


base-commit: d61c3cd83d7d2d9dc036f7a9554bfec8be62219a
-- 
2.53.1

