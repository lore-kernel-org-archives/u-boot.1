Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F208606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 03:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wFnEumxC;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xk03LGqj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CB18405F6;
	Sun, 29 Nov 2026 03:45:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MaeI0FmcWSFM; Sun, 29 Nov 2026 03:45:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7589E405F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795923942;
	b=O/A6aen/nifsstqdaffQ0PsHU6a2eBCLdCgdckhv73YfspTmTAqSS52CrJmesaS1iNLg
	 PCw+XVmby+d44KthpUzkR12QYty2aNG6sSn4cDr2mkAZKdipXfL4TUiOtbPkqcoA8+XXR
	 5NiiUaEb8UFLTZEe4RH5rQ/1w4JwK919+rLf15/9lE9jpsYsPXt85RseD+X3TE4uI6ki8
	 aI2bp3Jrk3AUtCBLnSAknRcEsV8mZPE29jFmnwB6TyA58ci/qrSd3vZS44VnYJ8lF4Liq
	 2UyI2uAq5JC8VO/r6+ylFCvhvDs4ckGeWCqrauF7GQREvgRYcutJ7H9u6DAYWlmKx2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795923942;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kxJFRUtMfy+qj3uQUitBdxRG6499AhGlXz1nB07vuVA=;
	b=aYpv+rNXx08n/k2TC6hmAcdol1NsLaYUWmNxIPjFkUyBeKVtSshiVc1PDIpD5DTEq9X6
	 PVmgUf53KQoX8NBHoHwpHJuQ2aG4CGuF9JlQDRTzQnf0kD0xmVikWn22Mmtcn6oN9wY42
	 vUypV3y9DssLfJ0XRMf3edPTD/Sy14tohM4wYgrnIPh3V29YCsy6bliJZ8p9+rUCPHK/j
	 F5Z0SNOTFNSnRUTBVehsJz5mbTcGqXYi6Fbq1xMbEq30waQd7JyDASHJNrKawTzYkvtgf
	 MurxiIcOFa0/TaN+Xz7sJK/1icA/q8L7D2TWrngVCMOscGPx7g61z7/sWokxWTvFCSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795923942;
	bh=kxJFRUtMfy+qj3uQUitBdxRG6499AhGlXz1nB07vuVA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wFnEumxCvHL/4c4765P4Aor+f4w63DXEfh9F7IbCIAh5zvw5vDKpHuI1dVmMbJDjX
	 vKD8Zq6EVXM3nqLohBz0bwGIEGFgk1eWB3xWXWItWmjZ52yFUhyZZjNjVNhC0aDZIY
	 4rQf82OSIyIPWnBTAp7IVTtgfT9Lk3iUPrWnHyAq+IDhg4TSeAdIK5N9tbBFXI02qs
	 fzu5aOrL6N81zbuTu8vO7kABKEEm9faY9NV8xEfhW8weuGvXKWVFJXjIbm2BuVXk2x
	 o7SGb3SGd/mNy2LR6ck0RkAReXj1syI+q6+mcB0AaZQz9NnnJQ0N/99/Lev2Mvi+/q
	 C109eoR2kBKzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7589E405F5;
	Sun, 29 Nov 2026 03:45:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 33AC149D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2516F60619
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FM6E5nbUHOX2 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 03:45:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31F4860616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=xk03LGqj
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31F4860616
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:39 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-862b98b2e47so3640866a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 19:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795923938; x=1796528738;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kxJFRUtMfy+qj3uQUitBdxRG6499AhGlXz1nB07vuVA=;
 b=xk03LGqjXqiXEZnXYZSPRPnBno6qwMw0sU7Lhij9br3xaFKMsIZV852mou5NVX8jBi
 SM9l+WsOxoTVC12aalLJZM7czHc/WexI3mIuq5u3WkCpQ0oi1G9y1x6bVedLshEQwraA
 vkoj50jyKsV9FxUOpX9S6lzQCoD8YJ1EszaSc3lWTgtKuoLu8nTPSJK/IIQ4OEGF5Rhi
 KlxdxY7yM+oPoOYFQFfUcZZgpcU3wPH/OB0+01ZcbbzUzzsoIIftRL8399kJDBVpQs45
 5NOomtZVM377E+xmj0poF8y0p8WGrBXWIxlcAfDsdR0hzufYBlFzEnn0q3Ug5CSBxvFz
 ocSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923938; x=1796528738;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kxJFRUtMfy+qj3uQUitBdxRG6499AhGlXz1nB07vuVA=;
 b=DQdFIQSbYtKSSEi8Wa/j0TEgq+52voksagIrLNIvi0e/05wfzZQAx7JaWcvmHvFmPo
 ja9FspsuIgW0EmiZo4EBDR/62xzSqA6CVq2yu4UVmq2F5q4TFJsQ3YNCiyQM7RuTa+dP
 SRaJ1pJl0kcs6H46C8YaOj4Ivrvra0p7EZ6ug4ZLLWhpecPeGIXeyCFu4DB6w4N7cVgR
 ilJWYtKYnaMNgdlwv2uQxi+RIPLR8ZJd6k3v7Pt9VUtXKEu5cNJs2w8ypWbQp8SFd+Xg
 iF2roa7XgdFVZmBNtOm7hERy6VfmIAazesATnYRYi1sFihl++hoUJdYzPxQZsXQQEfZt
 PmlA==
X-Gm-Message-State: APuU4Z+Gr11shMMgIEBLgZK9HagSGG79RmhS1xBQWe23oiZcAzZiz2ak
 T2RSa9h9/ScDTarVOxgoA0v0cYhgA8nd3QyhJ49KqoVxJrHTBmKpH1Xh
X-Gm-Gg: AZFdTZePViivS2O6Kj524ZK6P3k2HqUgXYa6wiM47is2y2pGZDC0/jmcnj8/dLvoDlm
 1I92IrSjgD9Ts4UMTvYbp4QTGU1ffPOjC6D8M0arYVO5lx1epVTjWgUw6epNZxLLQEs/9BHJwTV
 VG7NFIwhYytj/Z1XgJYTQiGNBh9L/dQ+Phgem6gQaL03bLFAd8+ftEqom50xgzMNzoIzkRA2QrC
 6Q46grwyDCV7LkQHd1mVWoji017z/mx2+1LtvkIMPXsAtcoEG/Md/t+2pDM7l9Dwq1mrVUrRt8i
 Yn8r5rL7AMNId+NihgmrhGNAlKRi207HoYd4YcdsQIAWwR6UD6uYup2O7oW7sX8LM9lKIpWBI77
 wBXAFBsZqYOG5j4Xui9LRREMTtXh6NflmKlFdm1T2K+Qi1s5RJiWMvfXjqnzAAIWa+rFlG9guQ7
 LCdEIPjThDuN3h2zq0qC4uMFarrNCd/CAazK1CKVQg/pImX6MRU0Z6KPUEBV3g0zZZBW+b0Jtp5
 /+imUrBqgGuIYX5GCAYtbTSjbpg+0YsMZ0SngZJ0OkNetaXDxvXsw6unq5sB3Yov+XtCsKFuSCK
 QNzgvQSiy+RmG/rRBayUMmhPTdecORg4SCaRfdj0AahUj+ylmdNun+gt43AVS1/vhITpzWHWp5a
 NLe2mKmdk/IF+brcijc+OrtDdW+vt+U2IfW1cSHg0KOI6RHg9DeR1GiUvsX1MDlf5jOl69weCsy
 cn8XhB7zC1Ke5srm57Z5JRxVvTf/Hp2zw4Xq/e6rF0ajXZXtPrk1sWY9i6H2p1VIvfPQlobOkNH
 rw=
X-Received: by 2002:a05:6808:1911:b0:4a4:744:a4ff with SMTP id
 5614622812f47-57a06b237c6mr30311298b6e.4.1795923938585; 
 Sat, 28 Nov 2026 19:45:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60491337sm24750719fac.12.2026.11.28.19.45.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 19:45:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/2] net: make default address settings available with lwIP
Date: Sat, 28 Nov 2026 20:45:34 -0700
Message-Id: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBREr0K69hvaCkFX3sOwKOUD30BL2lI1h
 Ltb8AIms3nJ5M2szKMj9OyWrcxhJE/WJBCnjOlBmR6B2sRM5KLkXEjwSzNRgPFFMxgMgCZCi51
 axuAhcpAyV2VRVeqKiiXL7LCj97HwqH+cFE/UYdfujYF8sO5zXIh87/2/lsKhbQTKiyx1oeW9n
 xSNZ20nVm/b9gWEhpey4AAAAA==
X-Change-ID: 20261123-submit-lwip-net-env-defaults-v1-330a6588a9ea
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the existing default address and root path settings to both
network stacks. Correct the Kconfig descriptions separately.

---
Changes in v2:
- Separate the Kconfig description corrections from the dependency change.
- Link to v1: https://patch.msgid.link/20261123-submit-lwip-net-env-defaults-v1-v1-1-db2e3436c5c3@gmail.com

---
James Hilliard (2):
      net: correct the default address Kconfig descriptions
      net: make default address settings available with lwIP

 net/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: d778970a189b977c14f93961d7009f404d895b5b
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-lwip-net-env-defaults-v1-330a6588a9ea

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

