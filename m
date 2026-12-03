Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DEE606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uFvyMZ8w;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lMkRoT3q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE4D88666A;
	Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_hrvxWfGTB0; Thu,  3 Dec 2026 17:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1B7586610
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318373;
	b=eKmKVkh8SxecaLu+Y7sRK0CsdokE+9ZcoP/SVmyVvA8Q4kj+K5XnbXUyWkOEnfp7M3br
	 +KdFg2rTU+/XzkktcFYleG4MM3qkbg/zcKGoCaO2Z8KwA9dantK8WNYLAzu51MZIwG5T9
	 X0pnYixZqCu1UjDRfGzXG7Ben8N6l54lilVdnu3EIuf37tcxl8s7GxOkEcpjdYAkzKjZD
	 r6zuZGGXEg1D+7AS7w7KeQyxPmdWYQGHf5LdsRPaQeI+x3GuSsXsEtO8LGYhvMrF2DXjF
	 HvgMIh0/cIoxWbbV+XOsdF2Ju5uKmGem/6VRAgZ2Q0n39rcbFD2VGyHukIargMSHgnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=72gFFNA9O72GCJCG6jamFKvdwtrqMmj5CPGCEeRAw3I=;
	b=AmbXUo1Ty3D4xFGMtjjKxOPA7p6IDHKFE2SXCKY7nTIpSbL2wSIWv1wmyIGB3M4TOt6e
	 p/ikLr6cev1vWdHVGg1ZMyUQ9+VjLisXnsBnQ8/tiLsZAQzFxEZZ+qjJd86uY5apz5Ndc
	 FbTg8nTBD2Yp7rSU0FxJuN7Tk7oh2fAwzr+mo0Mxs2M5lQqu9I9VFmJhLLY0ct7Dhncgr
	 QxmngyWA/s3izObk5GxHs0uZAZTZT7ZnzVU/azB8GSnXBwgPshpu3AOqLeCi6TjPoJ5Q4
	 ehludPb+WWQZBB7wXQzP3IoZU0JQ5vS+ZwJz/tJcRBrJu+31jf1uQJcvWbDHtgkwOAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318373;
	bh=72gFFNA9O72GCJCG6jamFKvdwtrqMmj5CPGCEeRAw3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uFvyMZ8wcIvKJN4NzHdOB4wy9y7oq3QHZzsQecR8hHUq+JfRL1fosTgY8wHHpFfQt
	 9a5DlHH7K2DnSQ5UO2lNwS60JPyt056J+/IO0flMfVrKy4kh9scOKTWLET92w0OLZl
	 scZXM8VjEk6pOtfJq3lS2swVBKDAI5vX2SF3yLiCEHmda//doNkiwd9IhhSJdH9vNG
	 jdI4ceUkP3ouefTzu73B+Y8vfBC+mYLjn3+xfvobive7Ny5o3Se8czisIUjCe0HuYX
	 56/t9zAG+qZfRBf8gft5RTQpfDxXMhDmDdxxjm7FigYLw7eC9Hv+jYOyURwEkVnRZa
	 Mj38cxLyNTI8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1B7586610;
	Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ECD972C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DF14340426
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VXPudMoMB8u3 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C147F40312
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=lMkRoT3q
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C147F40312
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:18 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso64079f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318357; x=1796923157;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=72gFFNA9O72GCJCG6jamFKvdwtrqMmj5CPGCEeRAw3I=;
 b=lMkRoT3qQt3jL/B09N4dEFD0uxVchrzh/zQS9B5lSvaqNvEFYOZKRcHCMD8CkHULL/
 rEcjRQbI7Jqn79RQ5RynWrVQmLVuPvtc3CxRlvIgR4MWcODDKboSMlXaRxVm0hsG1LS+
 BzXk4xs7P3+CW+WOGNpkPYse79XjAcxK5KKW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318357; x=1796923157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=72gFFNA9O72GCJCG6jamFKvdwtrqMmj5CPGCEeRAw3I=;
 b=PLfOgjH1zFSIXZIeQ++85iRQlGnhqsVHCegJFv0a2aVMdyFmEycXROSAAPSJgw8dn8
 6UDke769v41/M+C29sBoiHjdv5asJ8N0reT/f+6DTG6xocqaYKBr952B/WH7QMZwJza4
 CoCPks9e5Ohx14bAQxezBAhNEjPSnYYtkBCIrpiqYBWvHwS0UaK3AlFcdA1DVA4ewbCh
 Efw2pMzihbwuOkDw1VIx+6Ov5JmqoJ5ypB+2DVeHf4/ClekfM0Vq6RwhBfSI8pEoJlF4
 QXgS2KA/+1S9F4UZyd9ggcidwM29AhonjtTY7uSF4PXDY0Wwj1NkQsftvLMa2w1Cqnrp
 pAKw==
X-Forwarded-Encrypted: i=1;
 AL+hErF3xTeIHuKFvYJyv/b8UslXp/VRZV2nCpdBHqzXNNA5ejbRAc/zP7I1fcTS3MVmc7AFg7BUIgo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9/opVRo9s66e5Vnxz0j9GisbKGb6E9vVWbLDWiOwiwQ2r3hxxm
 Fu1mHUd2MqIL+PUjF/Wqj2twEKDcMJ9ZFJHn6xKPcO6plJvW7rYbbIKaQJlhJoVGcZ0=
X-Gm-Gg: AZFdTZfrlF0Hb5Mc4aJpw/xyAk9iF7/5L+D+XB3nLVqilceuLWtx1Dn+otrujYysTSC
 CfyTAjvxY1KPkVNsmtYtieQpMOfibagMTNeCMvfX3ybw+n3eDkG1XCWZ+Bq050wXPJC1AmLc9A8
 XINOmS7U+B6+gmwYvPqv+RXtYlYE6rUP4/bB08D9+rtCzmInfZj6CDx2zIKCbd2Jt7VHKs22aS0
 yQ5BpA5Zjt532k0tWHclXA3NosDfxZhPmV3ZNHjGDZxwY+u6ZQS6758nJ2HgEDPlT7Fv7U78JBa
 KPZHOyKY/MnSjUzoiaFDg/kpWfZzxK4dWa1oiL/ND2aCQITrBCXA/sotV6g4uuqatiQVfSu+bLA
 vfmz9CguCzv5ufKuTj8JxSy1yXiJsC61vnYFr62iMadVKYuXBVEyjdykl2C6s4V44zfR7VnNv6D
 TAp4CAf4VnOOM1qFPqdC2MPb85C57e8+bn23+1g1I++oPPfWL/SUTVq32ds+Oq9CX7NhBhl8lsZ
 5s3Gcd6W9Q7w5+qCm/fMkkno96FS1K+J9JOctesIFQRQjABvKYdQrPCnguDnG9Gsvop6mHJtnEV
 coarX9BH+rdlTRQxkgaHdfqpkkl753ztFOhh4Ad3MUd8mMu3t/MC0oewsRKc3nnY2G7gtYntWwO
 irRVexEyCmHjN4ZcA1E2e2XH6T+iJUZ0G8FNcn0HI7Tn9CG9Bn1CUfL6RBycy+Q4v4e3ZA8t8Jk
 YsrcLwwJVoyRtXgZ3n5GnFD2+cRFUchT50W+qFguqLUFB4w18=
X-Received: by 2002:a5d:6f0c:0:b0:48d:db77:d124 with SMTP id
 ffacd0b85a97d-4abad5ac893mr82129166f8f.6.1796318357072; 
 Thu, 03 Dec 2026 09:19:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Olivier Moysan <olivier.moysan@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 10/29] arm64: dts: st: add sai1 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:55 +0100
Message-ID: <20261203171852.62649-11-dario.binacchi@amarulasolutions.com>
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

Add the sai1 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Olivier Moysan <olivier.moysan@foss.st.com>
Link: https://lore.kernel.org/r/20260820091652.43541-11-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: ec9e6b832ff186db9fe4a8c9e57ed120669229d7 ]

(cherry picked from commit efe29427df55d919eb9bbb319e6f4acdfd14f4bf)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 695c9d771853..002fbc724b9d 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -520,6 +520,51 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	sai1a_pins_a: sai1a-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('D', 9, AF3)>, /* SAI1_SD_A */
+				 <STM32_PINMUX('D', 8, AF3)>, /* SAI1_FS_A */
+				 <STM32_PINMUX('D', 10, AF3)>; /* SAI1_SCK_A */
+			bias-disable;
+			drive-push-pull;
+			slew-rate = <1>;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('D', 11, AF3)>; /* SAI1_MCLK_A */
+			bias-disable;
+			drive-push-pull;
+			slew-rate = <2>;
+		};
+	};
+
+	/omit-if-no-ref/
+	sai1a_sleep_pins_a: sai1a-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('D', 9, ANALOG)>, /* SAI1_SD_A */
+				 <STM32_PINMUX('D', 8, ANALOG)>, /* SAI1_FS_A */
+				 <STM32_PINMUX('D', 10, ANALOG)>, /* SAI1_SCK_A */
+				 <STM32_PINMUX('D', 11, ANALOG)>; /* SAI1_MCLK_A */
+		};
+	};
+
+	/omit-if-no-ref/
+	sai1b_pins_a: sai1b-0 {
+		pins {
+			pinmux = <STM32_PINMUX('D', 4, AF4)>; /* SAI1_SD_B */
+			bias-disable;
+			drive-push-pull;
+			slew-rate = <0>;
+		};
+	};
+
+	/omit-if-no-ref/
+	sai1b_sleep_pins_a: sai1b-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('D', 4, ANALOG)>; /* SAI1_SD_B */
+		};
+	};
+
 	/omit-if-no-ref/
 	sdmmc1_b4_pins_a: sdmmc1-b4-0 {
 		pins1 {
-- 
2.43.0

