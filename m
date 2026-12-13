Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD14606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 07:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QfH3t0jk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCLGurKD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8977F606E0;
	Sun, 13 Dec 2026 07:35:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EwJ_pT7tIYRu; Sun, 13 Dec 2026 07:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B2EFF606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797147329;
	b=bpeMTHt27nFjHl7buWwm+SkJBXtbIvd8W68hltbczXkNMpmCu9Mqzspi0f/YPV6En37k
	 KMiSFoqc6F+1tG91mAzZUV9AU0QGwzXsqZUB/YNxeQe2LPK/xpFrQYv8Gn+UsI9pIa778
	 27xA8Z+E14pIs4SU+eHlvdQMz9jqkyWjkMcqIFdaQI0tu+aVHWnpkGYP+xOkFgrq2Wm/v
	 J7uujDgV8KOA3X4N29W0vQVGfKPrxqKm1IcY/H01AO/7365WOVHegyjI8mLeF1a99qJ8d
	 qNpIqG+SQy385MAnN4vRq3bPTQWR5QxxrhlgDAFR41b5oba3pU6jL3KXqqzCin7ASzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797147329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a4LjA7V1d7RDGsudgIlrvRzVBaPkiC9aDfOwscj/8ac=;
	b=q5FAmFcr/8f7+4YTRlBQDZQ7SichvdzmcA3nk6oDI1gkA4pOOQWxlEHvd8+XkZKcHMf1
	 h9m57Ehr3/15Plu/A5+opwosuq89B9pg2+OhOHZH8aiMOkb9VnVByq89xnVElH+hLy+C/
	 NoxknkQv0vWQLIRaJE52/0paZTzeNVRMpO2IuTcQgOD2jPxmVI5Z0NFXPok1G2YnTmtpY
	 LGxVVlQqSmsr+V+RD5vdbhuiZeSBtaFzMZr24XiZG54T+w22nIHqAz4HM8OwHGxV6eEM8
	 LWyLIpIntcPLqwKmhinXD3na/McK7BoPduajnjjCdxS7Z4mW2BLBRQIkvK6iY5i9+JA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCLGurKD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797147329;
	bh=a4LjA7V1d7RDGsudgIlrvRzVBaPkiC9aDfOwscj/8ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QfH3t0jksd8Ga5At9ry7glFE6UJhSQ6WS6i+5BFdGuvHTF5EZmUaHdw34i11yefuU
	 6Uv/Rgg0/hk40ZeL1ozdVtmuuBJ0tJsfagpFRpIyJm1yTyhaI9lP1M3WSuhZgnHPDK
	 kQjpzk1zTl4f3E3slNug1RN4APw3+BZWBFAX8orOSD7v/ZBrLY9ZE1KD1tC4xHSgp4
	 YSUjKAKSk4AjAj3q/No2+Er1dBQTVUlYLSjhJCSsP/wMf81Rk7XWrUqO5OwEDc8sh9
	 LQ2USKGfaB7cxM+nn7GgO1xI9mvcHjkCoIe+7fKcGloSgYLK1Iwjtw5PyLkraGQ/5y
	 AdjnX+6sN7Vxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2EFF606A3;
	Sun, 13 Dec 2026 07:35:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F19E372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 217E7606A3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yw7Mz72i9Yc0 for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 07:35:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDE196069E
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UCLGurKD
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DDE196069E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 07:35:26 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 250E683FEE; Sun, 13 Dec 2026 08:35:24 +0100 (CET)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com
 [IPv6:2607:f8b0:4864:20::1230])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id AD9D883C2B
 for <u-boot@lists.denx.de>; Sun, 13 Dec 2026 08:35:16 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so4248313c88.1
 for <u-boot@lists.denx.de>; Sat, 12 Dec 2026 23:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797147315; x=1797752115; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a4LjA7V1d7RDGsudgIlrvRzVBaPkiC9aDfOwscj/8ac=;
 b=UCLGurKD9pT/hqhG+JcU/bVJRY9z4PjwiWUbutEMr7jE1sF21VLMRDppcSpO0BeHZk
 6g/eJ85u1DrUf+8lPPt+u1S9zNROZrNxsKinu+3z/Xf5d/uzAiE3YWVSD2htHxK0rvij
 FWz20nmL9/auDuiEL0Ii5abfKBS8B4sh3AIkPvgK7jVI2VfZiljagIYny7KzKvlPdBoY
 9Y5yol0gRVrsavgjV4zymKDEYyDJUfGiNsiWhxonjnObdCBKy//Hm+Hl2AaMS7vrJkMn
 iNwqfzWxGBWXs2MXaMyxFXrwtxWMv37tfTENfHTSEK1sYIAUrOWJmdP7m9uhwOeeIT7y
 YAqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797147315; x=1797752115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a4LjA7V1d7RDGsudgIlrvRzVBaPkiC9aDfOwscj/8ac=;
 b=z26pchXcdPDLTDJVRBaufxIWVmRnOzN+F2uJSOTBoo/iBujA6TjKZaH7gSu4lLyVx7
 GNovmKn40mIPyscQYUzUI+5VHSUXcbADp+dFEMkMEte25EQz3LTsuB6JGL7rHNdarHZs
 YWqcafn91ynLxFBKl944+AQ/MLQaWdnXdoBdvMzjvNozvHPhGp6DsGeh7AV4teY7/uH9
 oFnW4Th8vKgQV7TdgluLX3l3pmIWna0BZwf3mvZULkIxsqETvubBhxe9gKR2l8wUApbe
 OF2AC09wiibBRYbsQe1a4qDWlPbfbYp935ZgA1ls6GCSuUVBUeCHfxQg+72qDdlx1CxG
 5GMQ==
X-Gm-Message-State: AB4q+uEnIaZYyMJGuONZx5NsE+rd6krkjJncGTg2c1pe0PiP9pDstVPZ
 cKiTxnkfYywafqqj1/hdLvgFadQRhhA2k00Nvx3npY11hr5x6Odubmf1yu+ELg==
X-Gm-Gg: AZFdTZemAIy5JN0UzNUK4GGo91cRMoeO8QgL+IOYm2NkPyH3v1EuD6vKTTwviN9i9UN
 NAswc4iI+QxPi/oQfeSnJmgjpdzzvMXWc9IG7Acc99/U22ni5BOWul/M6GQhBWJZtKx7k89GwfB
 bhNBrh7U5SXkadgXd4TaOyqlKYEhNAcuQgxMg+DjUgsUYgs9re90hMfrqp9Laa2ZkY4j6DBoo/P
 b63eqZZMjNripLNIKf9ZLNwsbwn5S0KyfTRMBTqNhCqhbjv7Mq33RLFi37uux5husMM8zXE0aVS
 3GC1UoxQy1cL7vzPmBG/4ok+1wnvQYITrqwME2oynmH6TBRvIX4UkxhPd8wRH1mhnSSVCERwNHC
 7/glBTw+WNChv009eW31KFAIiqzbeYX2ok/v/N7EBLK/qv3zUhO3/nhcRbRnp/KK7eUA0W4h3kU
 Cy38PnhcSmPHF7FIqd23kPodYkiV7wNr/PxDCD5Q3K/epDWSVHQ0BIy1/NjiwNfvWJetPiqJ6/O
 mTHkO0i7uKxgfAiLZHj8WHf9MypOiZAZzy2D0Dbq9EjyDL6rUolNXEoeMS2Q0r3PUL8x/GzbnT5
 M7ga+tcWd9jky2CTHnJrmfF1foc1L95YHkl5zolYejnuH7E=
X-Received: by 2002:a05:7300:5b89:b0:387:490c:a366 with SMTP id
 5a478bee46e88-389fc9b2ffbmr3402301eec.41.1797147314821; 
 Sat, 12 Dec 2026 23:35:14 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758e914sm18335636eec.4.2026.12.12.23.35.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 23:35:14 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com,
 BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 sumit.garg@kernel.org, maintainers@aspeedtech.com,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 2/3] dt-bindings: misc: document AST2600 BSRAM
Date: Sun, 13 Dec 2026 13:04:31 +0530
Message-ID: <20261213073432.118642-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
References: <20261213073432.118642-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the protection and board-assigned payload resources used by the AST2600 BSRAM driver.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../Bindings/misc/aspeed,ast2600-bsram.yaml   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml

diff --git a/dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml b/dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml
new file mode 100644
index 00000000..adea6546
--- /dev/null
+++ b/dts/upstream/Bindings/misc/aspeed,ast2600-bsram.yaml
@@ -0,0 +1,44 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/misc/aspeed,ast2600-bsram.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 battery-backed SRAM
+
+maintainers:
+  - ASPEED SoC maintainers <maintainers@aspeedtech.com>
+
+description:
+  The AST2600 battery-backed SRAM exposes a protection register and a
+  board-assigned payload window. The protection resource is owned by the
+  driver. The payload resource must be allocated by the board description and
+  must not overlap another firmware consumer.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-bsram
+
+  reg:
+    minItems: 2
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: protection
+      - const: payload
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    bsram@1e6ef000 {
+        compatible = "aspeed,ast2600-bsram";
+        reg = <0x1e6ef000 0x4>, <0x1e6ef100 0x30>;
+        reg-names = "protection", "payload";
+    };
-- 
2.47.3

