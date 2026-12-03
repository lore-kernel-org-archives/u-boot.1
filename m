Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7232606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a0WRItnH;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WKEbNl2k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 898E986689;
	Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oq6YSwCSNL3d; Thu,  3 Dec 2026 17:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E72CE86677
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318368;
	b=SlmQYTGYXAuRB8aB9EzGI2LzxtjnR0IjXX9U1mFtHhH0aVZTtPTXyWcAE6VOL7so3gj5
	 Fm12SXWpmCHgD/bsmCuV8kdYBwMfLOWDW6Xl2rhpx8BIV6aJT/OAZUn7sifx3fCXjTPUJ
	 zdEpcBx7O3UHUmDdDvg4Dprjgg+8RkrCZYHCb3qcpelT7t5fKReVsZP3Vklg44xxI+GIJ
	 rsa7n2KBwIv6Nuwg9NdHZJe5ynrU8PHkrNzMiPNZifZnzV7q5xeOxOx1vGvYYipn7YGQR
	 dXes1sJ+QTEIwV9dNlhEaga8ws3JxWAfsl6gpkAVK0xm37Uhaw1QJJXllPpI6nmjTxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jpsp+aDk+l55C7UYy2EgSxKC6ZlreU8gWU4e/FApncQ=;
	b=tZTUTz9WA4AwJB+yhI90H5FbU9T/PFV8wjtuaqyXH5Bt4qFNvWhwto7bxFcAWhKTsbrD
	 HrbAVi/HhqMmSDHDcvHiJ78OmAVNXHOUo8zNkvos9Dd7ebecYSC/7Ms3fGj4bloCthBdK
	 xRKBYC9qtNC4+0fRBQNG6x/Fu9TCuQjJBw5DukkRT0TBdGsER3ds7K58NXKtU5BNHUK9a
	 v8GkeRxjSBZpMxsBHLMpqjO0IGq35dSRNIsfPUWiUfIEC4OBdpYJD2XRyXYO053gd9bko
	 ZTCGxOIMO5GcRXeJsDAl4e+JfTxIIc8G6QyJqT8TmqxVJiyV5q9DQJPA0bB6wrqOnlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WKEbNl2k;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318368;
	bh=jpsp+aDk+l55C7UYy2EgSxKC6ZlreU8gWU4e/FApncQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a0WRItnHzOOrG3Axb1Tc+N7TIbj5KaJEFyVnpQEoBZgTLZDCqItKutYACzkBogHlL
	 37zUmH2+JJFp7SZ+zjqmmDx+cXsCqhaUiR2xiZO0VToEk9sA+oMEZwjsqpDSoprzZn
	 5XNe58LAMarj29Gi5guetLjiR0vIMMAmN1EsuZwuryiYomNAp3t2edDM+zg/HTzS03
	 bsPNgmlRYgh1IxXBXZPPb5I8uwbebo5PlpPOxTF1fvnNUdxoPG9VInUEp1uuCz85TF
	 o7Xuk8QmdIlwQEfSqDepFDcSt0z3CESeSy7ElMRJh48LTQ9lvjKGakVhYPWjRqxpjw
	 Yi7FeFdNWXUag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E72CE86677;
	Thu,  3 Dec 2026 17:19:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 285ED2FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0ABB28660D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pxXsAQ7uknsF for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6330786116
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=WKEbNl2k
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6330786116
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo38020f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318353; x=1796923153;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jpsp+aDk+l55C7UYy2EgSxKC6ZlreU8gWU4e/FApncQ=;
 b=WKEbNl2kJVol90ZVIvGcPSnc7UiCtE/I4x8w5wsiPbblboFTFyzWc+9w6uQQZebwdz
 OiQKiNl8aYCpH/Sf+YNv1gomn3HeLVNRXNhSO+1K6aC0b5cBCqN+uHDPPMw0/iU+2Lse
 /1QwUisxoUoIvsx34+9uhPi7HOcx8BBjgBBjA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318353; x=1796923153;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jpsp+aDk+l55C7UYy2EgSxKC6ZlreU8gWU4e/FApncQ=;
 b=G+cL/inWDerM6jfWsfvoKMuMnSoiSaTaZ7fd+UAp1IZRgTX7F78FXtPyJY/2kZVf4j
 wo+/7e/1BkEpZDgG2+3HXT74Q0suZmNM2oPmpBNVktLWz59RQBJdf2xDunFUBhJZjVT2
 tWFhAXC7GE/zr34DsOEYfJqAIjPJX9jfa02tWbwwc7zS0jzPvsXYsu1cCgwkzvZoLG5C
 hurWOzMigy/ruxYqOi8Y+2JCQziVsYYfNZWABkg+R1jwCjrYS3XWLIygAXcZuR/aOpJR
 qOeXZC246xfEmi5iT6M8o0eVYHDhYLzQpGsilpUepgt8IcwMKsg+avghvvWKQppy/xBT
 gfGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFe1uvFF/Rv5Ebr/0Gzh/l8wPrK4rjSCF2RXxqR6vatAq/0ety704cTJjZiibslSw47WWopuIg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8/oHFGX4lzJMdKsXBmRnIhHFiQHsdhHUZ9GmslI0IljtbqHsnK
 H4y+cT1cAW+j2ULX34FhhqpiLIPM4H7YtB/hjOAVHA6tPPckVWjtKDZr2Ivi1ojzL3A=
X-Gm-Gg: AZFdTZfMFmeUV/dVIFm7+RPgOslZMO9xZiy5IhpJZQrmOhxpipQUhBCvHH93B+w8m1w
 6KmgD8alokFmTnPVuRO+RVSe+nbWU8vCQkebwayxOhc9ezon5YZy2AV6/gkHSAznnTFO7jMfSBe
 PzwVJtH554RP0CCUycx6B14aTyb2c2ph08WyLDyRkczkOqUkeRoiBiNUovFsbCLn+6T3Ln0Xrcq
 SEHVubbggR8lTCMe8g0PWdhsi1n5RHewr8p3yWzlwxvSM6pUdd5YcoN3bPfD4wSRqFaKJPBBdfW
 Sb2NPyY0lBtEhq8T2veQvksm96/66aN1fbmTl5MgSXIUTWZIdFOJCPh4KiC7KHHJbyutsZ2t9I/
 eIkXoAyD7YQcMX0yiiZZGJ3FsneXBLXs+RB1Afskz1z9Tuq56yd3wqZhBtz4N46QZ/KZy3MiKCr
 gGD/0YDalEWOSoqSPnnUMxy1dllHXXscHrWIYd3YfxnmL1BFai4wwdtgCInQDbUupznIc24aCxl
 Ymn4JkFv8o4Haq6ucIFa4mmz6FN4jrznmTG0NWWDVWGlkBjxD9nNIJT+TU+b+yJeeeoQvqhqxWJ
 Dd2KNrVEspWGl1r8MZuLbD12AnkfWQ9DCrE7yZ2hOp3y8zSJ6RtGjDwCLYqnm1Iy1QRm+4K6SqL
 d1l89dPdURXyuC3iF1N+dpYTpQTyQznLq8bMxW/jBIVYA//noMRfSi8nGuqSHctRA/USF5lIE9R
 LnzFPXW+btWqUXBgPNVEdRLPMxIRcSC/8DkHQIC/m8BIGLTT0=
X-Received: by 2002:a05:6000:4510:b0:4a9:6c58:1799 with SMTP id
 ffacd0b85a97d-4cf498ba905mr4187328f8f.13.1796318353319; 
 Thu, 03 Dec 2026 09:19:13 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 08/29] arm64: dts: st: add can1 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:53 +0100
Message-ID: <20261203171852.62649-9-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the can1 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-9-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: b9efa6d3c580feeb4af6204457ce3ebf351b2af4 ]

(cherry picked from commit e9b8701fc994a04a4dcd15598de7bbd9d81ecfe9)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 50f454630cf2..6482dd47e977 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -331,6 +331,28 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	m_can1_pins_a: m-can1-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('B', 9, AF7)>; /* CAN1_TX */
+			slew-rate = <1>;
+			drive-push-pull;
+			bias-disable;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('B', 11, AF7)>; /* CAN1_RX */
+			bias-disable;
+		};
+	};
+
+	/omit-if-no-ref/
+	m_can1_sleep_pins_a: m-can1-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('B', 9, ANALOG)>, /* CAN1_TX */
+				 <STM32_PINMUX('B', 11, ANALOG)>; /* CAN1_RX */
+		};
+	};
+
 	/omit-if-no-ref/
 	ospi_port1_clk_pins_a: ospi-port1-clk-0 {
 		pins {
-- 
2.43.0

