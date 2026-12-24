Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE3A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wm7q5YcQ;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=bvRDOyks
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B6B360C24;
	Thu, 24 Dec 2026 12:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yPD107kH0n1o; Thu, 24 Dec 2026 12:10:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 03E7E60B51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114237;
	b=N8745b6v5HKiqkcb7Ob93vvKFj7X1GTqCXgpICNT3IrOyWHEzulBXUZ2DqOARZQqR84D
	 1LZ9nmNIwnJJ/WXRjRQR6VuWyWPW7ARExwuTpLNnmB0N81//UVouPqa2s8BUpLKiukbkG
	 LyQfbnfA2ti/b9jKUk6SldbXpY+0pnumghv1FSpitUrKH4ahGiGs1VbEyKuz0dG78FvCF
	 ZtGqB+ytPd7n2pQr00sRcUnrlUQNDIDg1Cgb1vkgyewEV0BvRY1Ehq7M0hLGcAjs9uhN8
	 ai1cOgNoHn+FZP9t1Ch+4ofJmHC9XEO//3PZztAXCEG7wVcW92GTfb4ewSAzCiSaFsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8JIfuEN/Rw2tjCmZQOwP1vi9xE2JoVWflE3KXT3BGUk=;
	b=LXHJTgopgJnWKLKb13yTHAIpwLmfvLAX/KOc52blLFa1ZkQ0xpHgnTZGSp9bQDFjBddz
	 6anqpzTLYHTXJ53ubtZ28hrWQvQlxulxC4MgEuZn7pRv3LhbgfuHozQjw2eWSbVVyyEpu
	 pte5b5akvaE/W3OauoINNUAw/qUjTxEh7Cu1cnXDNfWTNGs7wyVTQjjYD4mAZN5SFWRKG
	 9Z96Eu4+iqtP367SmxU3FG/yKIgsPW5FxYDaDxxa1IHBjSc+1ocC0Ko/1hQKqvaE5mzvQ
	 cagDyOHl2/HuCtBpyd5FOgmt+mid54e69NWP66zLCQJHC+gEDsOpgdpU3FKr9nSCF6A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114237;
	bh=8JIfuEN/Rw2tjCmZQOwP1vi9xE2JoVWflE3KXT3BGUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wm7q5YcQI24qjKn1OgHjbttgguMjiKn0yPmkIKKSt6HvJh2uUiaSFVE78PYoSeLvg
	 yYlzD98dt2sy+5XeSTBp8fdOerFhIOxm96ZA4VSLVcHbyIG5Vuh3g6qewqI4Yb1JL8
	 3ueOVUhWwVG+Db0r+sQ460E9EI9QYaP/4k3PGbQpjWSZBfQvN3FXNoWiqKPsacvB+C
	 kZzitlUNYtkHujSSSC6JZnwy2pp2IHca2f8CiOzHAPnOyTeEMoi93B3s+493+jR1VY
	 849r3ReUk4t/O1q9Lv1vgENsImoV8PpeKlhkZpYTjZJ3nKQ1of3aNl2e0Q6RDWCYzt
	 QtUfUK3lqEBAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03E7E60B51;
	Thu, 24 Dec 2026 12:10:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91FC275
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 77B3140D52
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9PWr4yS_sq0i for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8FAF440D58
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=bvRDOyks
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8FAF440D58
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:21 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso1687150f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114219; x=1798719019;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8JIfuEN/Rw2tjCmZQOwP1vi9xE2JoVWflE3KXT3BGUk=;
 b=bvRDOyks+UOToKOOrYLF/w2aK3orhw9izRV0QAiPboMeVt8bK4fVfnk7/xCKeif09w
 4T+CQyfA/vsbhFaA78HC5oRFLyf3Y2HWYPM7yY/c6WBRQTI61hKXk8Q4U3UEAwoyaCfW
 4AOL3bqGr7442kDxLhTHqHdsW5T35JQgcdDVRxDJ/ocHWX9ucml6jcQPm7gXp9PJrM0E
 PH3XFpNxjfAIl8CMwwfyR7gLeq4p7YYLnhROgeuM5w0hJfdPUaoWqin3+zet2TJDDhCP
 CsHv7DJaAtLIKNw5NO4BPfSGQ8/Cwcihl5NBNgeQg0PNCU6P4XtNOwh2Hkwy6nswbMyF
 QIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114219; x=1798719019;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8JIfuEN/Rw2tjCmZQOwP1vi9xE2JoVWflE3KXT3BGUk=;
 b=dbyccqbqQkN9p7oYTqjpDZlOCrE+qru+DNFlXbHG/lIjYo1TtRXrJRuzYRktNENNok
 P0wQuzKPJcbG8HWQFIAo6LfI9Kp/mfH8aOyHaObBmXVSiYgmNS55vBisygamYm/BLJym
 KgrOgCOXaWRjW84Qkc9tcA6PKr49mu0fOyAIKvz4IrBUiwC4pzhOp56+V6OU7PqMpggY
 gS8UL0a4YE9CG9Nq9nghJwXdQo0WpFZG1sYW4k+cRwtXD0Z0Yg5fljb0VkfoxKKlLCNz
 cgMcyClW3DH6x+U0x+G5IsL6N803DcMtFJk+Zag1O9N7FHcY0J+Ag3fXspsnGTlsZIod
 uFuw==
X-Forwarded-Encrypted: i=1;
 AL+hErH8eaMpsz5yhYxJk7j85Cjyp2jNZVaZWmuZ27eLCyR02fpCiYUpYCDyPeo8djCUSiv2qS8rtYY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uESWRionVmR8SW38/Q5QPeX4ADRJ+uiWfEMak+QKgMmWoIk8fP2
 4gwJeZvGjWcP95Jj2V/1oPGysjo8hgJjri4cgbWTWeT461i1+YEaYN/aRR4WSWtcJEs=
X-Gm-Gg: AZFdTZdB1xS6XlkrRgA7ugzslLLz/tZ898snL5KQcZBs42b56PZizdYYBKsUWVKIknd
 Nv2hcSQEpfWUer2I5GHIHvBrf/mC48BQR3xnY5p+vRDkrQ5f+IjcK4DsRj6b9pWmE0aVBiwip4t
 Dgq97a+SMIo0h2hb0BbcG0TDTCPA+/7NsOp7OzSwZfsGZ8f5MD7O3227NmrybM9Q5g9YgGxVOQS
 zajuLwXIj1xGMWa8aEYj/l6CvQe3AKpdo7cfzBAgEj+l+UPbTUSQ5W/BbuTttNUoJPxVVvQtYFF
 7neEsXiFWV1zIHK/UwpnC0DyLnfrIceKyzPj2bxVC76EzYjj3HaoH85M+/6YdNZxD2WzEb77p9R
 yRkToTqyhkjq2z+D6lhZ+9MI+KsVvjFgV7yVibIBCl2qR8QUyaswRH6G52MH5GkN8AQq1hehLuQ
 yddCdQyzlY2vyZmghnTOJauBgIFSQk0hRIXQhZzuV//oW5trqGEEwPzs33rkZS+kfWShcK6+Jq9
 JVzhPpWJd3IY3zP+Y3k7+o1LetWLH2kXzMk0ngsSwkuZ9+m62rQid6SUS0c2nkvQn/44hzBsMy8
 2KM3lZ5Ec71xEzrJQnUNOtDBcRxZMchyr14dZFaSvrCPT4ZQLoezXeTIb4Or7zp2Vbzajl9qxBc
 wIFY0Mo1Lu28EevZU6S5eouT2XMhiuClI2MfnNOHhG5FPpYU28/yVjXL9A+q2pKgdlIlynqWFU5
 dPuwNIQWfPdUU16hMQYlEE61/su/1E/F6abF6g2JPP8cMSxJpJspyvMRjf/rsO
X-Received: by 2002:a05:6000:184f:b0:4f1:4ee7:4310 with SMTP id
 ffacd0b85a97d-4f14ee7436bmr3559533f8f.12.1798114219655; 
 Thu, 24 Dec 2026 04:10:19 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:19 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 09/13] usb: dwc3-generic: add support for Microchip LAN969x
Date: Thu, 24 Dec 2026 13:08:32 +0100
Message-ID: <20261224121002.254921-10-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Microchip LAN969x support, by using rk_ops as LAN969x uses single
node to describe glue and ctrl.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Patch unchanged.

Changes in v2:
- Patch unchanged.

 drivers/usb/dwc3/dwc3-generic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc3/dwc3-generic.c b/drivers/usb/dwc3/dwc3-generic.c
index 2406f844617..29f6f136da9 100644
--- a/drivers/usb/dwc3/dwc3-generic.c
+++ b/drivers/usb/dwc3/dwc3-generic.c
@@ -762,6 +762,7 @@ static const struct udevice_id dwc3_glue_ids[] = {
 	{ .compatible = "intel,tangier-dwc3" },
 	{ .compatible = "samsung,exynos7870-dwusb3" },
 	{ .compatible = "samsung,exynos850-dwusb3" },
+	{ .compatible = "microchip,lan9691-dwc3", .data = (ulong)&rk_ops },
 	{ }
 };
 
-- 
2.56.1

