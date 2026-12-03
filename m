Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17545606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gb26lw5v;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ZISkLs9Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E71458620B;
	Thu,  3 Dec 2026 17:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CFnv_35zpkWh; Thu,  3 Dec 2026 17:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97AA086152
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318362;
	b=ZAYa2D9197guhiluCqoYWQ6jSsXtgHxYMAuxtOAOJF/ZjnHd5s0Ena48dmjRNhf43DyO
	 QQrrc5X/Tg/y6rdCFUXuGhJSjnL8u4K1WTFiuTZlbjFPesKsWzdXLgvj3ixLgJHhYF8RT
	 IMQSk+/zJ6uvne2Tq8s8y4GvlAvSbWzVc8q5KzmT/TbW0AwoRqoKZzKuiZp1JLDOZ0M5U
	 w6qcUz5lhUO6Oym75MFnw5AqMEnyNCh4VLBSVA8C2iohWJK2NWBTnqtWYd/AElzsmxsAf
	 tqrlX47C1aVhnOmYQLrpdwN51NX0eBVmx6gO010I0NBT3oqdIfWZmOt4tdHpCxmCGQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/krHuJC9ShW9NcMkzIGR+6pdP2wDUKW50lQhoU1SG0A=;
	b=NnTHmwTBGjTSiOkmrMUJwSIOUM3lb5BPlJktbQhx2/TMy05sB+BgzkgYgjF9leZM8DUQ
	 i+ZsjGma+PZdSSPoLCp5VVr4fHGAdGiPZvsQNB//qxeewiCiMtnPzCLaX/RoMK1YGLHY0
	 6kkUMIGSuJvD/Oaxdjga2kVAAzs1F91hkz6wcLSX0bnfF1ToukRH6090yZWqMADR6uniM
	 fWctXsCuQ58SIPy0t9ggFwXrvwU9xtQN9hyxrAf5qIJzm0kIOup+FP1mGPo57/iUegxz2
	 PIBfRKwtHVQ0R3sauen2GObNQ5+CPPQuvjfj/SxqAZaKMm6L/q0aKTcq+4eQ4CvneCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318362;
	bh=/krHuJC9ShW9NcMkzIGR+6pdP2wDUKW50lQhoU1SG0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gb26lw5vPUbL6+ADpPfzR9IJ7mpQZZeUxKR5km52a+eidiEZL4GpHnNpk7vOpgiX+
	 RGoB/a82oHcZLQFMwrfAvNxLtoZzykXNHZ8EisLeVBwHZuk1n+a5eTsy4FAgkrKbOS
	 sgoC2+d/sIqw1Ld9T3CIAAZ/cet9xsu1oCbzLXpKMqQ6l6J/92QYUh43Zk4EHVjDWQ
	 hgrXb1FFWY5CEEvZfXRjKLsVI5bD+V/0p2YnIsTRo7RyemutCBN2wsflyhOmKUu4Ww
	 aZGuBOR5Rsic+lp/jiTe+muP9PYShk3Lq3Wq+vx/mUCvmMIt09tvDSDKMKzh5tv9JB
	 +9Fwji0s2bhJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97AA086152;
	Thu,  3 Dec 2026 17:19:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B5212C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 896736132D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdsU8jwZRxK1 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73A5A6132B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ZISkLs9Q
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 73A5A6132B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:11 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso80691f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318350; x=1796923150;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/krHuJC9ShW9NcMkzIGR+6pdP2wDUKW50lQhoU1SG0A=;
 b=ZISkLs9QHsrkqSxQSur8mgpeUfUrSgowtaTLPP/o3FLHsZ9KKrfkCx4505pB+GrIec
 it7DZYzE/TBAJe+qXdMqfMwQQPwM/hzLRoBuC/K2N42CSaUx/eBx0n+6WZt3Nf76bfJJ
 P5voAS8SgN7svahPRIJVxQEPudxvaynOoTsZI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318350; x=1796923150;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/krHuJC9ShW9NcMkzIGR+6pdP2wDUKW50lQhoU1SG0A=;
 b=VSoyiuGSyHKN2IhyfE6oYylX02AZ6VtFFc9rCiTm4cG1qBuHBhb+k0g5z82ztqqH68
 bh+ds9Me/qo9eYxbQeYwIWHJLsyug8YyVsXbednKo3P32cp7lHAF3E0ctBAuDs0vn9lZ
 sWfN9Fc+PrUU4ZhA5kxLuF08a0g0+4kWH9+/DAt4ap6TX5KGCAOWTsW/m8vDVZTTsIfK
 jOcHKjVvrxeF8e5+ZmncQBW9eA/HKsJ4daNx7FpNiWc/v37gxf6VXr+EC5ZoduW/PR56
 u0kOblvANS2MM3U7QruA8KukdhYEBzyupDsj8Vh2sUJnShUiq4b/xnkxrew0i6WLRStc
 JK+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFztnmJ6i3F2kg0k0IoVdy5qGojDY6BmWbDEqyrwiJR+SuIDJwo9ZZena8YD295x9cSJUZqPTM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9cR5ARV0uj0Y4qNpG8pWtUhKWLOygJu3EgchHsLw+OGhBhmVuk
 wUaPIVYA5BGqe8tZSVjDvd4x9jdBc3tzJIOnUnodMJgBXxQuCN/Q5lnsFI2FDVtHc3M=
X-Gm-Gg: AZFdTZcxRxf6c8Jnok0xNtIGoc4rLbLkH26QElSa7DmhnVSk5ELsyCeSFG0ImHuzees
 tAL5GZTZfTxMc02EbeVLjJ6x3HwvlMmlU7Uq3SBhnfOITSuM7WFNzhw3qBKjoG0CVQon2vUmprj
 /WL1CZ7m4YVJNMt41MTUOGnu+lcNlw1oyYbugANAN8uUYHZv08J4HiJ+7Ydv30jHvD6TbaDFJFm
 PHblDFikPqFIXIj32U1WXsk9xJ9VAjyyeECxUSDnxLuL2AG7WHTeqVW2dbFbMwia8jvgJ5wi5El
 qnaCsYmUrD22y+DfuC7gfAgEyHGZEsP/1BBInPtKUi2TWnGEvWzBhFGCnCHdnqNTexbDe9lULWQ
 l35HyRJvR4rNGCExt5DUkie0L+odDIlTmV0efwCZOuDe6StjkVwmdlJaAzct1Nox/Xw6WUq4gjn
 5Wwjczw9eg4X4gbA535JiEKRxCOJAqkK0JYLqbBaMU74Edv3QmJzQy2joe33lb2m07g3mmeziMN
 6KtuNxynEb1z35AQGpALhOU04hYHkp2BM1ldFWvk/arSmweDBrLK8SqDOlM80JpBRQ4btiGpvQz
 AIIa1JTotK57+MTszITASQk5V+QnOzvGu17uDEbRpOzyi8ewiZnPkwVNNCw564rnYSdPLtZNG7/
 u1YWVLR8wBF0RcfVAZanYjVUuZ2s2PxKVAsDKp7hQ+MLhVnxvT/tJIW3geykfAQ0XoFZHdqQmxQ
 c6vLrkEyQ6Lu+QmHMErfyGJqCLow==
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id
 ffacd0b85a97d-4abb47b24e7mr86184400f8f.24.1796318350158; 
 Thu, 03 Dec 2026 09:19:10 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:09 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 06/29] arm64: dts: st: add i2c1 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:51 +0100
Message-ID: <20261203171852.62649-7-dario.binacchi@amarulasolutions.com>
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

Add the i2c1 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-7-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 650d83cab19ea1acd3c1a17583d91efcd1688a7c ]

(cherry picked from commit 7cac3c4a9f9b57c8e7d4c1430991f0df3b0883b9)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 456ece7f8ebc..db485b9ed904 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -203,6 +203,25 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	i2c1_pins_a: i2c1-0 {
+		pins {
+			pinmux = <STM32_PINMUX('G', 13, AF9)>, /* I2C1_SCL */
+				 <STM32_PINMUX('A', 2, AF10)>; /* I2C1_SDA */
+			bias-disable;
+			drive-open-drain;
+			slew-rate = <0>;
+		};
+	};
+
+	/omit-if-no-ref/
+	i2c1_sleep_pins_a: i2c1-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('G', 13, ANALOG)>, /* I2C1_SCL */
+				 <STM32_PINMUX('A', 2, ANALOG)>; /* I2C1_SDA */
+		};
+	};
+
 	/omit-if-no-ref/
 	i2c2_pins_a: i2c2-0 {
 		pins {
-- 
2.43.0

