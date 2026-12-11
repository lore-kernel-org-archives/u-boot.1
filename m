Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED57A606A330
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZZycaNR8;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=x7BylZRG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BC2F40BA1;
	Fri, 11 Dec 2026 13:37:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKE5PsiTMz4w; Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7FD8C40B9E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996276;
	b=ZYVbYW7iqwV+FoB2M5o8Z15oQFoQ8UfhSHxSEJTMIoc6fRWeI/HYDc73YhLYdgdwxlGp
	 vvTviwGC52w/+4ygKA4zCcbpX9XhGHEYmzEeqscxBGVWQxx9uGnzDPYQCDCRzX4zC0Hss
	 qjKCvLwoE2JCz5h2ta4Cbnn1TfMT2bv7yg3XocnSRtjOX73kWOBft3Jfkr0Oby/NQC4KR
	 dSPQs7mmHAIpNNb3Pgv9JPYufCsTgkDUyyB+5gbLtNvT/LFd2UZn4XG13DTbz4+3TmLdL
	 /vVfSKIh5+CgK7azDR+W1i9WFtGVjCSF4NkoEiM1vVORVGzK8LLHZfayZeaLl14BGQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Z3EbMgNKNi0oFoo2ItjHydWFGeiJuaJW3M3hlC365aA=;
	b=MEe/ioZUs7fL5myV8u5L5F+oWDUHP1igySgF/vrm7BKOsw/D1QGv9SvJ/cdNrFxz+7da
	 NPZhfJZNkzR+xETrGGXI1+vDONFVhne/03XWIsGkfzS79dvSC2Bam88SCEjhiDJ8ot+VQ
	 lnJ2O/5IAgYPqR5HPeI/I6JNgAm3r9FqrzdCX+VlUuuaIUuMAjb7X/C1pOvJG0NfDyLlx
	 OTEcUi0MaW2dhfDxQmP6OTYlmwwF2IkGRzjEcAfVJUoVYOiS8I/UtlH5SDoTsgi8Xkdle
	 0rtPSJmXdrM0iZr0CQ8urL1hDAyjJMR/BP1Q0qMBTtXFQETQK5UCMTc5HpVx1ZrUG4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996276;
	bh=Z3EbMgNKNi0oFoo2ItjHydWFGeiJuaJW3M3hlC365aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZZycaNR8cIULJ8jjDh1CfdzMSf0N+xUTORrQhB0/yoxsSIPVQVyzIXuCyzWdYj2rH
	 UqLrOd4euejaQiCLckA05uvZ17dvlNMnSKJLx6mePZ9M0VXsssVFqrAetJyAJJpMCa
	 St1/DKxzXzgydh/Xe+nKOFohraoydig7ALYVBSoN+10bMUki96gfwkvPq8I4tB6uFn
	 Py8r0gvrViQJwUJOA4J29JfJbEwurFSpHb1XHYNDPFEhJnQIy26ZJMxqVgyuVQbs0C
	 cp/0BP32vMOynZCBStmElpaf+5YAoYHJMcXtXduL1zRxzAHliLaKSvfMsgDrFIVT9T
	 k316+bKFpMuvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FD8C40B9E;
	Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EAFBE111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0DB460AD8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ayHxhJVD88Uf for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC1A260ACD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=x7BylZRG
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BC1A260ACD
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:48 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso600516f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996267; x=1797601067;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z3EbMgNKNi0oFoo2ItjHydWFGeiJuaJW3M3hlC365aA=;
 b=x7BylZRG7+5yEJ//1WUkfY04ddgLMpK3XlRsAI5VxsxnTGMObWxxCA3iIMRkyUKJ2g
 wDzVFdo+W6nO6D/KbBKJ9Y3vcuh6KnhvzhD2VGfgmQP7oyVaBHyjVRvSo7EwRsH+xMtA
 LzFkq0PYa2Unz67dA1z5+RTeATK4IR8k7hv0/YrqEkrKOeVySvF3JkSDu5jbLRmAt0ip
 A6SxKI7/K+1V88QP4LKxfVYUBSbiswiEkCkVUbiQtlwOVVk3GAZ3rhzB1FCokmJt/Y+B
 B3qhiuoKMnFZe3eHBwJTmDzqm2rLSzFD0mH1hlyeQUmvwXK/NaDyTz+dZkFRNVwT6z1I
 qf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996267; x=1797601067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z3EbMgNKNi0oFoo2ItjHydWFGeiJuaJW3M3hlC365aA=;
 b=kWUt//h/KWrHLkqoCI/u/Pfsx4JJqEs/qwJ4YY0FY0mIdUdQznbZU7pkufDXuGjWiT
 7bELd4pxzPppsRZX6VRVuHybmymNTzt/oeND3UsVeScJjkOMq4I+ZZweT6M/TUPV1OCw
 2q80x4YXRu+Tq7lmcQxpSjiYLHGaqvN49UTlIeiCkSrMLyY1AkdGqbDw2mJuxmnK9EJ+
 Lm9uirXvEIdf/zT94SYVtHAAKUhf3GTDf5HrXobOsJc6endPFsujQxv16xQwV2bFoAs/
 nHodD8eYwCCtrzrENv7Lfy5B4fvOEwGAKOn14h7o0q2ibDuDmE4/9ILyEPmA3mFhFI3v
 K/TQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF8E3wtAOl4vgdOhPOCK36nYZ+TGE+M5BL9+gXBqCq9ZkAMxXvJjXQPQql1U8w6TEBXeQ1e4fQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z97Jv9j30wsRBgkVtA44YwG1KB5HN4jmJWGwDw6jiFkbMjWcsNK
 YPAeZv2bHb6yMRqW1HqVJ0kSCYP1yjrHzNxLYXrevGtXV9K9nGa+60nuOp3l963Qk/c=
X-Gm-Gg: AZFdTZeV0xD9v8zwyjRf1VOO0njK7qS4+fjyIR+Pw2HsvlONaWsG7zgXPs3FwvvYbUk
 H7avMUn6TPcFGilMc3uZR2jjAzpbbSXT3+UQDmHMI8YABCMHqs6TJe+1TZLvwvhbfGX61m07nrq
 tL/uq9y5qLMSzqnO8FV4dEx2jXdJDeIE1/AE6NkW+iSBvuhNFLhEsXXJdLrnVJ13rB3IugBULyX
 DfwveAZr6j9mZZiWtfzyUrLn9yGhVWhNvemohY2HzW7pHrhdE449ruRQP/T78Ukma/JIr2W+Cwr
 FBDGsNIkddjx0LJBE7KFEIroY8nOVLCVur9G7ovmbqbaW7D8KqIC/2+rSUzWRz8xCShquYNXNHP
 5FCerGNH8hI+jtnGZXMlv4P6D0Ip49Fli5MIrW9nKR2V0xpwvtGo3hYmO0u3QlPF/Oaj/WksRCm
 ZUh4kibpPy/nPX8Qknq48iDc8HBaX7cpZauc3JG0Jd64olwEL+GiPFaJEC56KfdwSFj4dac/x0g
 Gmx3NyfTyBbP71EAxXJaxTMdAK8+CS2sOWwlw/Ifnx2PTcR5oCQKUbwQBhFIz76Jf4OJ106kiso
 44dW2Ity3OQWkmNmldRBSVT2sjinYBG54QHpVluNbNkBddudZYgERd1gJzuIoVBTh1H0bSQdZ9Q
 Nxr08elOQSmFU1RhPubtfdmd/bw1+Wh+MjyOzXO+me9RowdUeTW104t9lKV+Ix/guzwv7uCgvgN
 I/yq857UwCOaXZjZ75dHxSBV6KmEatvi4H1a+PcvooGgHL
X-Received: by 2002:a05:600c:3e0d:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bc27a06d60mr57194525e9.16.1796996267097; 
 Fri, 11 Dec 2026 05:37:47 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:46 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 05/15] mmc: atmel: remove duplicate depends on ARCH_AT91
Date: Fri, 11 Dec 2026 14:36:23 +0100
Message-ID: <20261211133730.975206-6-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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

Dependency on ARCH_AT91 is duplicated, so drop the extra one.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/mmc/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
index b3731dfe4a1..b8735bb1f56 100644
--- a/drivers/mmc/Kconfig
+++ b/drivers/mmc/Kconfig
@@ -597,7 +597,6 @@ config MMC_SDHCI_ASPEED
 config MMC_SDHCI_ATMEL
 	bool "Atmel SDHCI controller support"
 	depends on ARCH_AT91
-	depends on ARCH_AT91
 	depends on MMC_SDHCI
 	help
 	  This enables support for the Atmel SDHCI controller, which supports
-- 
2.56.1

