Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0449A606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hYERHBYt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z0ffHvh1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B7A561003;
	Fri, 18 Dec 2026 23:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PUSbpRi5caoS; Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 45F7D6100E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637935;
	b=jqYLWl7Mu90+IcPecFMVjpbO/LOdxpY0ZZ1DIDyivFy8mLD6Ip1isRAopo5w2/DEQovT
	 TUkM8e/5bNE2+QuZpuv5cIVbnWK9VRcnIkndlte/uL59RJphJ2k2KyLJ2orfMNG3ATyY8
	 c6yhSI+aQvM9eoeuxd8p8tFgzph26+LjNDcSpEQIbu+WcR9NQoWZzuQBGlzC7Ftb5wFq6
	 6sbYNRD8pVh6a/d/20sWSqW46iBPDj/igmfjAax11FTZZViIBwkVXFgbmihA5pCiC0FLJ
	 NlhLkxyJ2lXWG0in2jTP/Wsxqh0QujZ4FYJgdifMrb8ZqyhNb9hkzVoUrizd6kZd3uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RRatPMHPDeRIY5MjkU6PGybSqdmQejSXmVjbJlGYuO8=;
	b=AIE42bjvUs9LLg2ni9OHC3DXuuNLGmFoUb1smX+F1U/eFKOOklueK3DVq6gMsJ49ajL4
	 rrOZwrSFnKU98G2hxUD54Sp/E31iZRcpp53dNXwdchO3oe/ddM6i7cEnxsOdYXXXe4J20
	 GT/crEYIZq4GDfOVurTG/WclK4S7mr59RSAskf/xXdkj8z5zmuiVmK2emF7h7hTFHZjY6
	 RrG1480tzlZV1kLClPpnzrPz6XsV3DFA5SDI2x9HvVpJDq2iUnu4nYXBF252IDv6zDuV+
	 VrLMWJy4bnGt48hWCz/TP9AicKYoLgot+WKcu/o3+HVPBTq9xYTEp7ISZgPAbJqX6hg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797637935;
	bh=RRatPMHPDeRIY5MjkU6PGybSqdmQejSXmVjbJlGYuO8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hYERHBYtUkv5U4xAzGfAia1YOig7mWhjDqwC2p06yZayhy5tgrMsunziapcfZ5CT/
	 kOppzFyq1BKBSqqqOYB4axBkNt6eXV6ki/tzHJ/DQ+3bS6S2YiSdX3NRYIWqam8Cpm
	 ttyfzc01WlsnmghKKXm40fPuIvoaDWrHGQcUcHWYTuppezC0A4Ja0xJRChyhXaA6Z8
	 Ca/Nok32cN4Pbx8wpEaPi5k3Qo70LH0FyBH1j4oXTLJOdj2zmpZASS6PRBjt+GFFAX
	 PRRGPpimXq65fbbNCqOfDuT+qkEhfNENJvNmhdHfsTRO9mJ4P4ylRhPmNng8zOkbRs
	 oMy+8eyC2Mq4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45F7D6100E;
	Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1E86199
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B3287400F8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zF_ptJZyEZnA for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:52:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E2ED40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=Z0ffHvh1
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E2ED40070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:11 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-720bbdbdbd2so1144746eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797637931; x=1798242731;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RRatPMHPDeRIY5MjkU6PGybSqdmQejSXmVjbJlGYuO8=;
 b=Z0ffHvh1c6CG/sUIuarQUCRQWyV/v91cwp2RNHUO1x52+P9eNnc6SVkBqDuXdPAd8d
 VJaf21oO6+dqKVnFop88RkWOiCZ18bk2Vbi4FK93KsxJ5hHPY0hoe34xp9X8iT5haXBK
 o1LB2g7zJwgFFlfq9Ln8Z9+OHMgCNVM+YHyTRilKmD0phuzITKz0vOnrBSd5v44JAox6
 qP9F5urNbRaRog0fIj0IrnukbvKzNGi5LdlYwLqYkFkzMc8Paa6QEbv20uPTjnD/hxvw
 JocH1GbyBCnZ9f2XSaZx1NszieLYUHiAyqUSr+S495ygsj6rQ/70Vov5gLiRjW03WIkx
 8b4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797637931; x=1798242731;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RRatPMHPDeRIY5MjkU6PGybSqdmQejSXmVjbJlGYuO8=;
 b=e5yW1J/3LYl2jcThy0zuXWwjB+fQTu6KkbLinh0hEuGrmQ/476GYll7AegVCkvOT0K
 clQa0/K7Tb4TdzebLovbdeZ/OHvtVqfoxh4wmWw7rGAZMTbPKFJwxwoZeScaMtMaMAds
 ZUhetc+4O3pgT0u/mDCE48YkQk915CXpce/5YAn5S/zVkmYNfEqUe/SKaa0svJttxiZC
 2ASuJq+fu7bvqXOb5b/CQl/nPHJM/WZFCs6cYQEf7NQKWjhe7DpLA1Hurwxao2ncSPEa
 9a9wryC/RC6JBt4CoTnXMwb3Z0vSzIpqE9p5BM5aN5aqkZZ1aqX24vM2LRFD/Rr8kIRC
 uUqA==
X-Forwarded-Encrypted: i=1;
 AL+hErFUfGNHAZdQ9I0odPrK7zG1+fEUwJIVsRFw/fTLsLbkAomIKUKLNzdyW7vR3awP49RNY6J0Uuc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFWJ91YTpmijWxymKHqjrjjqmqtQFi7clQlUMTeK5R9LiFeEQcq
 PGelAwotbxZXzrKhkoIw+i+G4uRk/5s5RHUg1RSot25zWvMZsGI9eD4BqKXdaxWhanI=
X-Gm-Gg: AZFdTZejbMLKkBzYYpxwqMS66r7pB6DnVHwTCP392hj7xu2YWa3MUwb3VwVllSj4Sli
 PHLk0QjfOSUw9G37lTWS+zCspGeOwXSCCPp4qTLPyAGUJnUZbKysqFzkasQX6uGVphu5UbFAp5R
 jZ1MyGECcZqFH5p+djYk73HytuEGuTXsGEU0t4kh6c/QiGaC/ZB29NsVUYYGrzrUU6OucZ9EFR5
 vIXJEzKFyYgZKTQjsormgwIsixS73dix8206PBoJtzJIJhQdK3uSj34tD1gHzV1qVRq3AHDWDG/
 bac26u9089tVxSmiN6II0GmddIJE23eP2/uZhSIe6UB0I8FDrntxFY5/YX95TKU1e6ytILwqNmq
 EN63ke5UJebZFP1T2aC1LGuQNG7Xr92HrgsampuCLCD+2PDdMc/v6Ik9yJSewoQfblpzAwKMhT+
 YURzi2H9k7QwghZAdN7zBBjD0R3m27blwZcROqx4hQCltRM1FmJWEDiHTlJ9W+LzOPuOQNhOGaB
 pfIqt/Gtl14TNZSN/H+/dbmTMjjUCGe1/SfgOu50Bg6TJCM7q7m4zybrtUOaP+4b0Ex5GVf226X
 fk0aji1ck0ulkAAByDrw7n4VTj6SWrP9KvBfHG61mqAdHlneAY59Snc=
X-Received: by 2002:a05:6820:2916:b0:6fd:3c3e:3c66 with SMTP id
 006d021491bc7-725cd5fd42amr5102799eaf.3.1797637930758; 
 Fri, 18 Dec 2026 15:52:10 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e5827905fsm236235eaf.0.2026.12.18.15.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:52:10 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Subject: [PATCH 0/4] clk: mediatek: catch out-of-range mux selections
Date: Fri, 18 Dec 2026 17:51:40 -0600
Message-Id: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTtgAtroVcRFO/lrx9goSSuB0
 rsbdfkt3lspIykynZuVEt6a9RkrzK4hGbt4A6uvJru3R2ON42kOLI/A01JYo0dhGSGBW3Heonf
 d4QSq9Sth0PI7X65/56W/Q+bvjrbtA6jTSj57AAAA
X-Change-ID: 20261218-mtk-clk-mux-index-check-7c8d2eb8a59e
To: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=871; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=96aERtqxhNGUsD+TvjQ/hP1+Sj5d4N2OzPQCBCj+fYc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJccQjf4N/4qHRnSH97msQTqMFX02ZGrDJVlDN
 pOx03dKGYeJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXHEBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AONQH/A/AlQE75CMZlnyURRr5iUNlvynfGuma5U9SLgy
 OYJ3vEAg9zHgtg8bgfeIwMW/bB3ht20lmrLCJxxaYjGCzdxVowki3Yb1R2t/QnmQ+YRwMAjwKRc
 VuS0mNOLB39gBnu/CIUegr4pNND7duiZt/PKMwJs8y4VdO9n0LPtvXrEitOMjTa6VY8kJX5WMjU
 rIBl6s88/7L2cIH/5mmLxqCMlj+BzSDACII3ZdpcWcPNliEmNk4CMmcHFw05ATSn550dqYL5hc/
 SgNwJfXwO1PvEB54CDn0NLmtGru/fwo7X/C/udlA3YPHt4fpVrz7cqB6TkwHuTn6Yx2j9Z7jBUp
 kDnE=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As the MediaTek clock drivers have evolved, we missed a few small things.
This adds missing bounds checks on clock indexes and makes clk dump
show out-of-range selections and void and same-block parents.

---
David Lechner (4):
      clk: mediatek: check the mux index against the number of parents
      clk: mediatek: reject negative clock IDs before the ID map lookup
      clk: mediatek: show an out-of-range mux selection in clk dump
      clk: mediatek: name void and same-block parents in clk dump

 drivers/clk/mediatek/clk-mtk.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)
---
base-commit: b322dc679d72bbfb5c7fb2690ef198c880054a66
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261218-mtk-clk-mux-index-check-7c8d2eb8a59e

Best regards,
--  
David Lechner <dlechner@baylibre.com>

