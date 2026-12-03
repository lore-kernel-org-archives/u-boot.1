Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E1D606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ukHuFZay;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=S1sliFRj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 100F9866F9;
	Thu,  3 Dec 2026 17:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aen8xUauAt_D; Thu,  3 Dec 2026 17:19:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3E45866EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318381;
	b=p6a9+W+JoxWoQ5zo7VFEgkj04F6xezeHCi0juNXTYYX5xxlg0fjT5vpGOzBB+kyIZddI
	 AF4jHObXHAa3LBXdyR+9SZyGTS030h/6934aXngqZCy5eI9wiXSaLQZmGkwb6ksGnEtyK
	 dP+21l0IxUZ23YrIl7V82hv6S08Qp7PDZargwBGj6Fs/KwvK242CkW6Lr3c4xwNvPa84D
	 lsDifNhf3gy69V9SAD6yBKC/aKjjhbmZWQSeUclB+y9euh6khcF1c6LXhN07pY6WkDOeT
	 B5cEaf7Qpf+IpILPBLgRNUwYXFsva9v7AbblNHskMbIbLuEglOMgOUS+KNaZa+budaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318381;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZyTii3rbqlgQb0Lw0g9k9IO51BXgBPEyLbRIFVsQ54k=;
	b=DsVZBvneCuLe+Q6frERDgCYAgD/1gO+AqFJJ2t3ycbLz31e+T1X0mDR4yS6m7cgUM/qw
	 BEBQIcV7PJeA4kV4Z1+kXId0yp+KSAGUIRgvpLQ2j1B9bMRf98cM8W30Div5fotwCZ6b1
	 tVgHKlwmvoyX8SPKIiVHzGhflTJZQTEK/yMJVNPvv4dAtxVDQ/O3IszDtJak+uN3aNqYM
	 I3h+M1f76muymuk+CbSyNRltSHoEqslFGniV9TkKAY/3AdmW77O1q3H5AE0E+OfYvXY11
	 jg9VeFQ3Eopc8JZdVltzz8L2M92BOBVLbOmjLLZsAhgvbr5u5gCLE3s7qFAwJvBkBFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318381;
	bh=ZyTii3rbqlgQb0Lw0g9k9IO51BXgBPEyLbRIFVsQ54k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ukHuFZayebG4SPIgXEvYVWppOY17rzikCj1io3lo9oSbQcJ0hTKFjqGPGqA3myQSB
	 v1r8L6SUrY94mTfxXhsCS3Qfb5kTjImSTVTJl/Bz/fNXawwWKI3Ae3XlzOh5FvI0U1
	 niRNXEBm7OvdVKG3+zPkHNNV9NgRj5sOfAzqp0U+BDBk0qVOP5a8gCtkwQIS6WDyTx
	 s/mNhdsgjwB7NF5MBhvg+xteu8txhhWRZuR057HrHAv1tLolri2hCyRy2Qf66x/WKe
	 R6dUvCa1dHk7FaxgMwCthvVrcL1mARt9pj9jYce53lsmwRJUYLxar5Gtjp8Qbrid0O
	 SOiwpQGCadraA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3E45866EE;
	Thu,  3 Dec 2026 17:19:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 57C7B2B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A5026132D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t6YCFiDiJXBI for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 206436132B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=S1sliFRj
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 206436132B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:23 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so90928f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318362; x=1796923162;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZyTii3rbqlgQb0Lw0g9k9IO51BXgBPEyLbRIFVsQ54k=;
 b=S1sliFRjmGTbIAq9bcTEuP2IqUflEHdb89jTupI+CAh9NiJ4DQSXNgmWdQP9oikR0c
 WlEmIaXo8MAG5hA+KRChRa0T9nC/T4806rlk6FInuZkKO6wFTLl9tlyztFHH878cYuEA
 Bpywc6SkbY9knS4aHL8LajWb7yu+Hw2dzwE3U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318362; x=1796923162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZyTii3rbqlgQb0Lw0g9k9IO51BXgBPEyLbRIFVsQ54k=;
 b=fkrVu7PNzglloISWRiHANBnkMlwy4JQUl+avxYwiWlnJrtJz4Vp46ULiczyzD7df/p
 oNawuCLB91nOw19eDq9svQXZqBqQNEuWbDSNoT2rGbBeagbjC6vzm4Rj8qg3pa/VONK2
 DmGrM4nnqzcxdiRlZgbl6XcNUx7JJBdjOLMNMexbS/cegdyddCJCnJjJvZ/SlzREj6YX
 EzIYItNNUuMsui1a7J1MbRbPi8zHLm7oTHEeKkzcYkPAEKjCOxTGRMUfbhVvZs8J/LqG
 qqq3kkR3eY8SPiGK40CM1VC67pKzFWNMmGyxif4X5rGTNO+AOe0kQKkI8DFDZ47C8xvV
 SNiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErETrj5uveyuydh+Q7OwTEwJuArSVyCRmjzkbAvywsEUjPNMnVQWJ0vR/HVAqnwKfoTSlHL7Pnw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z83vnRljkzPI9hsAMLUyosvjkxPmJekzsy7tt7SwymDBh4PLE83
 VaSgajXxKN1EzsQDK07zrG6Ie/7E+vsG70CIh6OZRAnLXOmDatd+FVAyRMgu+NLKDBA=
X-Gm-Gg: AZFdTZd1mCDg3dAoJ9QOtZwMvio1ywwEwhaDY38sQtJmNrnKtKjYlW4bNcC0S1g9SFP
 +c2yE1Jiw9Jfn/BAKM5QGm8Z+fFmWim/fTCJypfGvbxI+LZu9R4F0q7jHn0X9RgAgTQpXlMxdvn
 Aefop/NvY8n652AVi1UyoheVSpjyLjewFIFdjb7ytEYHd+5VOaMs1ZwhZvrvNmrG0hMNp3xIzF7
 x4AwwHa8AuuPsodGe77cK6PsRWDIX0bkWoDOAMyLOi1ViBCFAZBXqEl+lPHbuypuGNS8rKCocSW
 fFevVIEjLgierOx4IRcVyqMkU14kM76o9dQQXzhp30fou5pydNogukNRuhLLHrqHzBi7vRh9Lhz
 EU7u9yr4cI3ljGjiBa+fIEHQneBEJQban4hdk8GlMQCcVXRivyo3hD8NyjxYu7Py7BkFEPbdaBB
 eE56fEjYaepADzRSvPnbDqV0B/EvTtt7GG58AXy8LXgH3Zalqj8ch/Qx6AplkQhjmn3wbEaGM+V
 lMhu3DE41MYAcarTjAS+hvISFJUkqgcNODvJg44qchpxKRD2qFwICORMZJekqkWdAJ1JOCQ71/q
 maTqxJoyZy2xfk3RoIUkZ2ysRR/STLiJoz/JsrE9XLZrqbQEGgPXlSYufD/iPfgwCYZ9N7sOui2
 MBdH8A0eygJUHAzHqaVE/wGz6v9GjKPvIrP/7uolpCCGrohHLrJlOjSxuwoL6Ddt+FnHh2HGGc3
 7fisof63L2iwqkxGMY6A1qHtWBH5yCDRfgTvb6YTI+5vFZCuY=
X-Received: by 2002:a05:6000:188a:b0:4a9:dcdb:2e23 with SMTP id
 ffacd0b85a97d-4abb4f59b64mr82761415f8f.56.1796318362013; 
 Thu, 03 Dec 2026 09:19:22 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:21 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 13/29] arm64: dts: st: add usart1 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:58 +0100
Message-ID: <20261203171852.62649-14-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the usart1 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-14-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 2bb7d85d7a644e20b7b9097a966acec8edd5c7cf ]

(cherry picked from commit 99b28029f7153bab8e870e9510470d21f6722f76)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 4e570e2e5157..d515e44832d7 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -766,6 +766,39 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	usart1_pins_b: usart1-1 {
+		pins1 {
+			pinmux = <STM32_PINMUX('B', 8, AF6)>; /* USART1_TX */
+			bias-disable;
+			drive-push-pull;
+			slew-rate = <0>;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('B', 10, AF6)>; /* USART1_RX */
+			bias-disable;
+		};
+	};
+
+	/omit-if-no-ref/
+	usart1_idle_pins_b: usart1-idle-1 {
+		pins1 {
+			pinmux = <STM32_PINMUX('B', 8, ANALOG)>; /* USART1_TX */
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('B', 10, AF6)>; /* USART1_RX */
+			bias-disable;
+		};
+	};
+
+	/omit-if-no-ref/
+	usart1_sleep_pins_b: usart1-sleep-1 {
+		pins {
+			pinmux = <STM32_PINMUX('B', 8, ANALOG)>, /* USART1_TX */
+				 <STM32_PINMUX('B', 10, ANALOG)>; /* USART1_RX */
+		};
+	};
+
 	/omit-if-no-ref/
 	usart2_pins_a: usart2-0 {
 		pins1 {
-- 
2.43.0

