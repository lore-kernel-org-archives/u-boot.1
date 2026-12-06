Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C08606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JWNCcVFD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj0M5E31
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2A43606F5;
	Mon,  7 Dec 2026 13:14:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2skwIK72vvno; Mon,  7 Dec 2026 13:14:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1542606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649298;
	b=AspSyh1zQB8e7y9EgCFcYo0d0zvRaE0CP6eD2EpN6DrGtqwauWfbjWlR5us0gRQ14whZ
	 tf8vxFAb24H4Mp9i9PQYUBRLtg4cez7bnBIqi2RtRr+iSInZjSuQvwhepKZQml9+dHjNL
	 mxgMjUhJ8X+7gReiuHJPKrnqxfedxCuV1Idtq0mnUARgpNegBrHzc0Tag1CsAZQ6Tzb4v
	 82y9LL2+16tsdU/nlEqGJcpGyYi9YiAXIJCIN2lgcx25+OZN9Tl1+jJJr+GJh41t8lIOm
	 PR+zym/twgPqMbu4JHCkJUaNkAizFy56g0Hostcnix9zgQ9YMbuAxGPY8eesBDqewrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=yBa9w9S0hUN4Fpjgqi+m+LvJpEH8avUC8wl1L9FVjjI=;
	b=sXZaolnzalZYmUeB5PzwaJd9EjL4FQx49LLrzxsZ+rXLVU9agN4mrWNi+QYD99aBveQA
	 8V5xdEZUWibXYR1nTvRiRg3EiS937Afovtbp5ACK/VvgDb/lL4sE47eHn/+OSNh0gLXjc
	 U3hf2/CJFSXSTGeoOT7R7Efp2ppYqEqZzhSYzHxHFuRy41uyZKMm4iH1PdNxmxn4cj/iq
	 n3N8frWmoKBGqI9Y5aOLL7r3W0n9jo/6+gETZzSPXKgi+rkuepqCUVyX6LeSEtC7v6ks8
	 PKf1QTacDnbyvF3oqYjBV3X8hjDlRUVq9FyT7o6CYpiBQlM2f+SQBpxwPAHHH8Xp+8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj0M5E31;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649298;
	bh=yBa9w9S0hUN4Fpjgqi+m+LvJpEH8avUC8wl1L9FVjjI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=JWNCcVFDt2DAD3AkpZjKmXDhDDApMflVaWfbDsmSJKYR/nCvfUEMUg9ZW8S8eOpKj
	 jd/1W7dfsf+/DXefUrXpKD12pCCBVGkq1jdfZ44zsYDHyhXmK7+MDmWgkxKddsSoEn
	 pmWoTnfoupKD31f8rj+LHTepnAIzXCRze82RiBHyFu2kIJguztHj1uUjVfVG5kcHtG
	 PEz3LtuMMXLJgWHfJsflwBAqwjPJSf4MBvN7xUlRWSu6pKBAO5HmpQmNA+Sa2BEwDC
	 8L91wHAFjg81bOdsmVXRMZWV00qUweqMrVlRMzFxKg484sL/VDxOex2yutc3d5Em30
	 E5+yAqCuxu5tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1542606A0;
	Mon,  7 Dec 2026 13:14:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C86D9472
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AD8C96061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HtOOoipIDBBO for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03F3A605B1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mj0M5E31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03F3A605B1
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6AE443502;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 55EEC1F0093B;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796584460;
 bh=yBa9w9S0hUN4Fpjgqi+m+LvJpEH8avUC8wl1L9FVjjI=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=mj0M5E31sjp40kNq6yyPFjMq1of9rfme/Rfx+hEMMovVsXUghfuY9mJOWKJOZhmj9
 vTEVm/0/x1QIzKOUBta78RVJ6sht2rlEZQKcGrXAfrehGG3s70d5pcQcJESJ8XszGS
 yJlZ7h5FlBrPXuKV0d0OF/w9EHVKI9Qd3NOaaNC5und8+KZlHVxr4rhK/oukFa6Z8k
 98zq9J0TWg5plg6TQJ5Q5fPW/6jC/Icxi6McGNpkVsjBO3+4nGldUCVfrURIlQNBx/
 +GKSF01v9Hb6QyHprgWdsb5tOFWPYJilXlp08YDZC1HH1ySBxnO50kKQeN9KBKDKlV
 l6AGc/bgyRQIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C8D6250876;
 Sun,  6 Dec 2026 19:14:19 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm: snapdragon: Fix PIE text_offset underflow and
 PMIC button bind labels
Date: Sun, 06 Dec 2026 20:12:45 +0100
Message-Id: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK2zFWsC/yXMQQqDMBCF4avIrDuQSTUFryJdaBx1hCY2E0tBv
 HvTdvnx+N8ByklYoa0OSPwSlRgK6FKBX/owM8pYDNZYR9Y4fPr4wE0Yhz3nGHCSNyuSqa9089S
 4pofSbol/Q0m7+9+6Dyv7/D2D8/wAfKJsyXkAAAA=
X-Change-ID: 20261206-qcom-pie-button-fixes-104317c1565a
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796584459; l=1064;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=90j1BKXiFYsyqbACu8/IsV6j+EOIzfEZ29Y1MwC9sEc=;
 b=7xAgDaeHYXQc/FWD4J7pfGuTAL0o3D4c/6wZHutyIVo8UAuS6Hs7RfsYNBG7kakSHfmfx3Oig
 aZDKL2MENBVD495QNzEtKSQf6wajFb1a+trhdThTDgTcFbq1O9HhQn4
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes for Qualcomm Snapdragon boards using qcom_defconfig,
tested on Qualcomm SM8750 (OnePlus Pad 3):

1. Default LNX_KRNL_IMG_TEXT_OFFSET_BASE to TEXT_BASE when
   POSITION_INDEPENDENT is enabled so the ARM64 Image header emits
   text_offset=0x0 instead of underflowing to 0xffffffff80000000.
2. Resolve linux,code to "Volume Up" / "Volume Down" in
   button_qcom_pmic_bind() so button_get_by_label() matches before probe.

Tooling note: patch formatting, upstream U-Boot verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).

---
Lorenzo Golluscio (2):
      arm: snapdragon: fix PIE LNX_KRNL_IMG_TEXT_OFFSET_BASE default
      button: qcom-pmic: resolve linux,code labels during bind

 arch/arm/mach-snapdragon/Kconfig  |  1 +
 drivers/button/button-qcom-pmic.c | 11 +++++++++++
 2 files changed, 12 insertions(+)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261206-qcom-pie-button-fixes-104317c1565a

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


