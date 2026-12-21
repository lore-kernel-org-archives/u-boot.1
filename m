Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECBD606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aI0rEBcW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgMAlrPw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 917A14059C;
	Mon, 21 Dec 2026 14:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUcpH4jsfgNq; Mon, 21 Dec 2026 14:25:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 814A8405DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863113;
	b=oGiZF2YASGGB0MSRyaY9B8AhA3nW7Tr0b0X1Lv2BW3CI/im/U3C5MXLSRlS5acZhqIoB
	 5aP90JKDD+W8l78tIprj8P+xA04ZVswtKp8dena9D2Vy4GkilH7Hh2ZSrIhvtH9pp0rw6
	 FYX7aezLdsGUrfkru6R6lOA5A8oPpUETMWJVZASWrSfUEp07z8N/YTKmwierJF2PzxYVa
	 ifFfleFv0tVqbSz3VN6yJyv9bQZ28GkDERjjlTaGGem1fSKiWHUgwjr742awrk29ptaNK
	 e4k3jQ5Km0OeJBj2ySS5IjMWLDS8avPyZBhe3njAhTfDCOcc02/JIVMa700UloYtaFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K3j1tQgQgnBH2znQDWTt7AcpeZC1lFeMu6nJhpP7o3U=;
	b=Z7B4VQCm+0maX8PcjHfhOiuo/jG1atqiTQbdAyZN0PNW3P8UMQ1ciR72Ek+HutkNJofq
	 Y6n9K3q6sa8nux9tjHHEipCG2RnFFWLLY9KfSkjWziDAVQ2JIdHEK9N0wZmbVgN/zxZQi
	 n9pd48gC4h1Ca107OraOkiDo73pf6cTFr5Is1GpoLvwNh1G8tUK0rVKgfbUZgdW3TH5tt
	 SVoHSAuL6XuYV6j+3Zy9DwYlgm2L8+3blkZhngY2PVDhcittTyoaoNL5nd6iNfAovIfe5
	 wUzcz+s+5uCHT2V43jpqYFfRBlVJZnHKcysnXO7LkuTMfvY7oWsRbEuU/gzMsvJ3ptA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863112;
	bh=K3j1tQgQgnBH2znQDWTt7AcpeZC1lFeMu6nJhpP7o3U=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aI0rEBcWqmjRaz2XGTXIaIp+cuOgn+ENMAY/FCwfWd1fyuXb7W4sq7lKat/jXVcQb
	 dNLKjqtwlyaGxKzjxcxH4T1KqnCKWs1JqWvVpdxQ9gAZjMumwKH9ugbhcn2YwKga0x
	 SZA7rf5LN5V31+4RMcEYjPUiYwNCcSidhq5eeXlQxkj7m21xGm8VAbog/ugLeq+MRB
	 BuZmT9iRTxr5jAmsa0dSe5t50f6mHUmW3wUEdDsas2zcKtrIh8tnomwHU2B00/63vO
	 SUcXS42QVFjQXRRjzR2IPc2QvCZC0ZDnIrMEAib6mkSDi7d1tgi+BbOwdKQrP/Kfe3
	 SP/2uK0m/1LpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 814A8405DC;
	Mon, 21 Dec 2026 14:25:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E78E25C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 801D740120
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L_DqyacJfYlP for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 13:47:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8B39A40103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PgMAlrPw
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8B39A40103
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:47:41 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6d0207e15b8so1399822a12.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 05:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797860859; x=1798465659;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K3j1tQgQgnBH2znQDWTt7AcpeZC1lFeMu6nJhpP7o3U=;
 b=PgMAlrPwfuLEWhrt1c8ocRem3po/u3fVqq0Zm4+K4Nvf6sAdzYOYh8YULTRbj8Y6b1
 QBYTFLMMx1e79A7T4BlX1FBnx6RXVGKdmLHVZ1u+m0gMBCDHNcMekBNDnZ7G4E0chSU/
 l/KAMc23cndB2mUux5hK4WukQiZeWZoUh5z6KPaJX+aos/cOBldNtryR1BI0rpWYCXXS
 md6WcfFhxY0bNkOuzzRCWY2ctWoEfjq+uxycvA12V2WkGucZbIyOVE819+JzQGJd0xmq
 9Nyrv2yX7QfIwp0/O1eDqoS6WEYP4Hm9xJ6aXclxWIA7jeYRxS/O01NI56bELQ3clgfz
 d9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860859; x=1798465659;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K3j1tQgQgnBH2znQDWTt7AcpeZC1lFeMu6nJhpP7o3U=;
 b=eq3+C3KTUGM+ONZ/viUlAgHOyH4aZrdB5FMbiq8LDdG+vqhwN1B8GMnfKsMkcAg5ns
 iTetQ/e/bhfbr7lorqdYSY0rMi9Tu6K7Cz70FKDzotS67GjMoJLPwSVoSSHlAqR3TKb+
 odCg1l4hZI84vz61LWtR7psIdd3j9ThMx8kAX74hlO6BiSLcMKZCFOvN+PDCLviDCUOo
 qpEF5CQiMDTnlh+QPKgfMqrUfdaYUp4X1TVyYN4+1v/Vgl5YCd08fgvR8frd32dX8y+w
 CiyVr6wEBeEsCRGEnsal5NLPdJIZBemKQUaG1lNyo1WowlVUcfRqMW1x+mg+2NvttG0S
 cu1w==
X-Gm-Message-State: AB4q+uHaMMNBbrUZVKxmXCFiAQesIiAfsmDqTb+/j8nvJjoPR714ZNHF
 wIUiJir4UYrT5diekdcXS5eP2OT7Apcy5GtTrNprBykNHp+ipcJZugNwGOs1g3jh
X-Gm-Gg: AZFdTZca1yxmKbRN1444Nhw1JHZXeJooAg4emPDAbwm5Zp4725q1eveeGCVL92ovhK5
 xnkpJgpMf91cx+Ah/PCYzs6xuDEhg+CP3CvdadvcxKVasogOGxV7fHSXeKhYNhLofWuoeLsMMXe
 fBGK0XmaqZOUgDRe7w2XcfoYNlhel+XNI7q4BmUV9k6EYYJOSaJd44yzGt9FA9+IBjLUTHj2AvK
 KQyUTv4wNoFOfT5Pr8vtcnZ69MT4I8DaGpf9mvkuVeXjE+u+lZ/iwrSlPDhiufXyqok19+iXXu7
 BCFgZeT+b43v+OsY7iYICL7zrY4BWTf0TcrM1wgOkSyM2H49RdRT/ht14sdPmMt3wyu9j2xwQOp
 pEnGmAK/DcB9/kl1rGlRRmHH4jQHWFwSxYHYC79YGOy3KdRuJrI6au6kOS63f8ZsJtqBlIjlKnz
 VVTr6hOja3BvheHhSPvzd3FK41W+HgjwE+3cXUdMti2C6QO7eLVUwjTrhFyYTEuhr4JIlcwSwht
 qOaG5XTvlP0xJh2qwyqxz68SdYRnuPex4Jj/2QghuoCkypjPGhqt7bmv5hoTuJaiNiN26xnAeNH
 nPs08IBNRjPFAkja12JIPyOPTycM3NITDSnrkcEjzY0LQW8yQTXy9MOzgQ0=
X-Received: by 2002:a05:6402:c6d0:20b0:6c3:4ef2:dade with SMTP id
 4fb4d7f45d1cf-6ce64494184mr2496915a12.13.1797860859202; 
 Mon, 21 Dec 2026 05:47:39 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44824a0csm1772349a12.20.2026.12.21.05.47.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:47:38 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Subject: [PATCH 0/2] clk: rockchip: rk3128: fix the PLL lock wait and the
 SD card clock
Date: Mon, 21 Dec 2026 14:47:20 +0100
Message-Id: <20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDUx4zeuIhbUYBCkRSTi7orlt
 3jvAstG2ELuXWD4ECvL7IC+B7qv5o6VNM5AASVIhMqMIVKm9DSqNMIoTKqMKI3BBavhVs5vVpS
 /7V4PrLf3APf9AOSSnXBuAAAA
X-Change-ID: 20261221-rk3128-clk-741436a82275
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860858; l=941;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=LmeC48+OvLtEhS/CwRKS3XJl434rk8vmRIwXleCvOYs=;
 b=2lAPkvWL7SHMMNAeQmePdmH04QmrWhxWj6BQ4LtY0kar4Rvhy26AxfaUKmUAmpcLTCrKFzauA
 WVOdSWm2mEkA2nHrG0y+5AtqozbU5nFZrbPiFoBOF2LIOTxqFb3OIRd
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:24:59 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the RK3128 clock driver, found while bringing up U-Boot
on a Powkiddy A12 (RK3128).

Patch 1 waits for the PLL lock bit with the right polarity. Patch 2
lets rockchip_dw_mmc set the SD card clock.

The eMMC controller seems to have the same problem as the SD card in
patch 2 (SCLK_EMMC is not handled either). I have no RK3128 board with
eMMC to test, so I left it alone.

Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
Krzysztof Sokołowski (2):
      clk: rockchip: rk3128: wait for the PLL lock bit to be set
      clk: rockchip: rk3128: handle the SD card clock IDs

 drivers/clk/rockchip/clk_rk3128.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)
---
base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
change-id: 20261221-rk3128-clk-741436a82275

Best regards,
--  
Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>

