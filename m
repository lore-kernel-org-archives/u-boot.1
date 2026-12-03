Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07031606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PwnD3DsQ;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EwOK/3g3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0323865FA;
	Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-jTd5GAAQtQ; Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 25D0A866B0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318378;
	b=U55pY/dEl21KsSiJ93zIck34jcSjibOeEXtLarMf+OaQwSoVEyZAE7Y3fKMVMYfrj5fJ
	 2JI8T0qqlfkPkaT/MgU/cayxS/tOMKo6CL+e+IKXQdiDr57g6IBHOb4J/0qu5hKXr7I6S
	 cjXe/POkrWV9CjPEwq0E10LG1K4YeViXsDwqYz/Qvzc8pyrKY7KDYq5g/5qUvshd007P7
	 o2PAwcGAhEqZ7uPJiCCKX1Cahjcf+v5qUknYfV7ZuTvk12KYMEicRx/QUI3C4EgPAgHFO
	 IHO+3rEaO2S8rR4Wec9N9FoOZvp5xpAIE0nfpTSKasWRVBQUSf9ZSUqzQF6QoOQpOsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BXIsB4O0tF0T9HLMGeJ5ncXP0yiRX61C5rrmO5oVYz4=;
	b=qg/4GQaYBrx3l8AksTbSulvVnH96TeLZEwK0PznbTCS0NKdTrc+DDgboMuajNOT9vnIG
	 Zue3k8Pup+dgW12nVp600xx7isUXZSpyjiWI4ytHi81i0P9EtMiAN8ldU1kAA3+fauu4+
	 w8gWWRQ33XgaQAehKw4yutID3sblTQoGwr4bIQbi9P36EhWLUs6ue0PvYyOmy5lRa+LNP
	 kOVA95cit98RePlx/LoYOM4Sk5Lv73AZyYbEjLdWFuhtYxgzZzzoLjyIakKD/6YKKMU7b
	 SCPBhih5nd+Q36v3R2Ux1i+NC43CW+gOLD/k596L5bKqNDcoWEZX2bRcJ3K4Vkdqs6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="EwOK/3g3";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318378;
	bh=BXIsB4O0tF0T9HLMGeJ5ncXP0yiRX61C5rrmO5oVYz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PwnD3DsQBXHiAwJPP6oQxIOk6TQYaxNeH54N5bGyfCI0vR+OcmZ/zURCbuA7+Ic+S
	 b4fopKdeT2uYuKxbkCssYgXMSWH/Dh+UcBAuLrxkGetw0gYjjsNvTmXhapPTEKqgzK
	 BRS/EXMaIS8t4x2nytQYL/JvXoBBFlCP75trR/sdm1i3JnMx2Vh4XCkl/pDUrPjZOQ
	 xY2hW3rF6cqjXDNUh2AgNVB6eQMhp1pbopoQMnmVPgGdPECyexd0hpgDKWUTCeJYe0
	 0rLzLRUbee+AAxy/jqqkiZuybWZ9UJzJNFaynX5y4eXx5iYLolNQmXd5UejB1P+gv5
	 Z7SAUAa87zvKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25D0A866B0;
	Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B69DF109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B255C8620B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psIzGKUURUR2 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 72B8E86650
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=EwOK/3g3
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 72B8E86650
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:22 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso126521905e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318360; x=1796923160;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BXIsB4O0tF0T9HLMGeJ5ncXP0yiRX61C5rrmO5oVYz4=;
 b=EwOK/3g3KbYMQ+VvD+nMk5Z9CZ4QA21JE1AozbbSi5kBkMb5J5dqTgiNfcxh78q/2x
 vYPDxOrBKsvjbxnk9LSBArdODEHZc68ZJrIQjLUWCOp5ifcBjDmA5avcB7jOD3O0/2hJ
 8gis5t4sEqxSMtiIwIff76cjwo3UiYXQbiq10=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318360; x=1796923160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BXIsB4O0tF0T9HLMGeJ5ncXP0yiRX61C5rrmO5oVYz4=;
 b=IziGxEm4WiwKyrVXS5bOq76txRytWfFnzM/AEyBVLQiN3tZuINEFqwzI1mXCny54Rb
 /Ds/js4lHBV4Yi4tgmqKo6WnhfxcJ1Za2UBp3s6ty79CzPJDSpRkHitvjIruB3cX+p4G
 //xN1/5ugmUwEQWwz8m+iBfz6BcSA1MNZrHx4iHNS8jJRmKfK9FfC9kf6m7QgdzDKXjP
 J8AnGb58XJcKdaq6YAoZXfomxNY1qyu6IIck/3kSivVD+qs4PqpYwn3ezFfLwQ6JI/Zp
 whkK63/WXYvJUNdHpCX5gb/HJ7s9+KGmhTpbQLcrMrVihf0kGspfSij7giiY1mIDkfhe
 WZ8g==
X-Forwarded-Encrypted: i=1;
 AL+hErEkk0Us1HhZ8T9RtDeQlrCDmXCo5z7XNtlLpUmg4z3EUyK6kkzeoNdRwzyCoIxC6uMC3bI3rvw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/CUSrwDlKD/xlAcQ7384eIyCgh8MIP31mJiB6QgZMcduPkvrKe
 lmgvO9gRDbBh7n1e0KNKnuI1z6KZ/vMwaK2Rnml9k+jXG3qzO0Cqe/2X9HVjmxle2b4=
X-Gm-Gg: AZFdTZdK3I5MMybNQs9jF06dS3zDDMTrIzkHQG/qRXi70IWRQzxKtRyerLyM+V/exj6
 qZzOAhx7wowKBxfxgOoKif7jsa7xmVM/z3kxKbMcdKbMD5gTTm5oAnvYwdZxcaAu29zZscI41+7
 Ssh7cNR8o8OBkGeFmOP1ZKMboEtz4w0XalEGSuaTmI97WgGmED+uue8eTtLdrpwqY2oeQUGPoxD
 eegsMU726caSTaz8sO4J/ApuBQspZTGMoY06BlWfmrjcKy6iAczYuiFWGmyy0yG+F+sz/UlRyGR
 Nyjzg5iQ08ov6rgSO0Xa3qKpc8KNr2CYjpqjj6wNd7K0bgmOPsj0J8jK0tEv19xoFz6YPN99Ws/
 7fTb2adH15/ptFeqviTpLJoYuAtQZPqSeWiPKBZdo+m/+ri0xvB2/FoalvFet+6xS1QsVrs1fnH
 mMfC/bc1OCQ1tf/J3iTUu38zh7mu/xQgk9S/PzHeeKrVCzAEOVL0WIddDZJ2UtlEvFEZOs0jtlT
 Kp5HaU1Doxa8RiCn20YY6+0cCgeXeE3UbJwvX0v1ewqjBEo7z9veDUWqjNDzeU3mE7KHPjkJiVL
 JHqkCHvNQjm484HMTme0GUEb8G9zD6t7mgU2PUpZS7XZMaY5S1Jqih+Epx11LP9LjX4cKrtOnQf
 qbKwDM00RoflFhnQDNu9erY447A8HB+At1NwsI4vDk2Z3KTohvGR1GfWYJXTRG2OOR41xEIh4zl
 T2aumYsctvgriU6KNKVU4qu1xszw==
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr848436665e9.24.1796318360432; 
 Thu, 03 Dec 2026 09:19:20 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:20 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 12/29] arm64: dts: st: add spi1 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:57 +0100
Message-ID: <20261203171852.62649-13-dario.binacchi@amarulasolutions.com>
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

Add the spi1 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-13-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 4759748985fe4d4c25c87edeeca4b96dfa47a280 ]

(cherry picked from commit fdfa69e2fb0f024e72ddf590f82468e63ef9bd76)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index c816a6aece47..4e570e2e5157 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -702,6 +702,30 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	spi1_pins_a: spi1-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('G', 6, AF3)>, /* SPI1_SCK */
+				 <STM32_PINMUX('I', 5, AF3)>; /* SPI1_MOSI */
+			drive-push-pull;
+			bias-disable;
+			slew-rate = <1>;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('F', 12, AF3)>; /* SPI1_MISO */
+			bias-disable;
+		};
+	};
+
+	/omit-if-no-ref/
+	spi1_sleep_pins_a: spi1-sleep-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('G', 6, ANALOG)>, /* SPI1_SCK */
+				 <STM32_PINMUX('I', 5, ANALOG)>, /* SPI1_MOSI */
+				 <STM32_PINMUX('F', 12, ANALOG)>; /* SPI1_MISO */
+		};
+	};
+
 	/omit-if-no-ref/
 	spi3_pins_a: spi3-0 {
 		pins1 {
-- 
2.43.0

