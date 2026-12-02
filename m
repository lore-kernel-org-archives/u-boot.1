Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71005606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 20:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BSdY3cCZ;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=fmyiyk+Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DB2650B96;
	Wed,  2 Dec 2026 20:52:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MKirg3bZgvRX; Wed,  2 Dec 2026 20:52:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8920450B76
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244729;
	b=mkL2scUK1PLkTtOLAtpXSbi/vDivnzpdH0UBLxUUtHdnQGr8IAwVwZaVnOODc0vkapIE
	 lDiVNCB5k5++xewp8khuzdCe8K8zNY88ZW65QiOxcVIQS/BVhwje911ujuVoE425Humi5
	 uE1rwR+42FqmZYIi4shW59MHBkImuOwTB1cw+GU6WvpcI1uFWJeyvRa8Ia66Qd95B34U1
	 12JbAz4TIERY0hiNeqQSnnAxEolBqQu0jRFYyp3mI11uFKthouPWvN+PB1YO/zr0fZx0L
	 TN8os6wYjTPI0hw3PpySA2YRcU+tOuMDVn0Inn5CWlWSvvpR0L5POiBIMjeuHoyqNfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=E8KG9vMWiU6U6v/cbhG6RCnhv2jE4yVoiO1XiON32hU=;
	b=BH3IcIUGRiActV7f0JFEAzC887D2OB3dItUh2bOcvTMchcSRxIVqFvg4G3a4ylaFjtKY
	 8ElzDPUVJ5kP6NhEUEaCiFjNqSJXMs8RCJVBCRs5OYizjJ6dqBWDiLh5t3QzVNiCUCufW
	 /EV8CoOkFSgOCrF2F5/Joedf/16B49CBesoNcvSqot5bl4Jchx8f6Rdr1fxG4y0Ie6e+R
	 KR+QxZcYCALLRJpbpO/mJwoa2QEOEB1z8QWZMTvKFz5e09KTE+CNjGgTzXKc95IALj51i
	 Lnmg3iqXVedaJepuUVNMzGoR8ip8Ja3UUmafwi9lMI8cPjhWe/pLAVxJdkTTWzM6IFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796244729;
	bh=E8KG9vMWiU6U6v/cbhG6RCnhv2jE4yVoiO1XiON32hU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BSdY3cCZJanpG0qFuYfHd2MXAwdLfyi8xoLus59ZBv3lToTpFgN7nEZ6JrMhbjQcq
	 sJvAXrNwYoRGItiBSL/NjsMnrwRlzCxZRriw6CRAtycfLA1/q0zru1GpwZmwJa3Qml
	 kRrPsiBCqbr1tWn1NEgo2Kg9LgvR7YcaobEqP6qC20r6ge2IGr0FML0K6wz0U8kG+X
	 WpJoyMQ3g3SYBb3KtJr9lGPAVfXANboCAvaweK1+mwdeEWEPV8jrO00eSKoM8I7Pgc
	 es5/+wLICnTIYKi9gVF+o8flfB2a46rLuVVNK8vIY/L0feeMWhkDzlhFWsoS1Kb61U
	 ZHWx1Qz03quTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8920450B76;
	Wed,  2 Dec 2026 20:52:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A961239B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8E19A6FE29
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uCD6rRGjQ0L6 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 20:52:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D02DD6FE3A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=fmyiyk+Y
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D02DD6FE3A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:05 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8451a619da7so8239469a34.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 12:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796244725; x=1796849525;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E8KG9vMWiU6U6v/cbhG6RCnhv2jE4yVoiO1XiON32hU=;
 b=fmyiyk+YWpTt3WwMiByaLOAe1jBDspF5rAeLXYyO3HOi9w5BRHgeshCuSKeP7abG5x
 mA050weqc2H+FkHW91C1ZrYlJ+evG81Z6EMDk8A2UPZG0Z2MvbbWNi1cM2/Kq11g5GpG
 dupm84cq44SOB71Vf6nfVc5t4LhDSD6fYM2bE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244725; x=1796849525;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E8KG9vMWiU6U6v/cbhG6RCnhv2jE4yVoiO1XiON32hU=;
 b=1sAked3YlEHyzz9tVmnDqo6Z+Ioj+an9Z/vTIkjEc0fZbkj0ZxrPlmPO/C9Q4CMyY7
 DRYrJXbQ/3iREEhIZmEeE/x4NO6XkJznVpjDkl6weK0ow2qCGFpfJnPREMvNtWzlYeKQ
 +cZzwtEuG5kgXLN0boJOn0gAymJP2W2aXG+cSee9cdXNFumR6JkRXxZPbm4yiZjqSWgi
 13dLxgO3h09YXytmK0PPlQbVoyj/hDkY4FhZlvwcNYyMVi99Q9XxfZ8EUFQjGtnyVLFe
 0aHFqFhIR6iUaJkybDTXeI0wtkbJduEPoDpEQAvjkJpJitttLNjRZtoOjWcs5zXDZPBY
 JofQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHZtHDdtMoeQoY/WdokHHL41YKScuupUNM3EssjWWkfJQJMkpUy6IarSMEq79XMnqToVLA6Kzc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8xY0fQXDhvSN3laT1CFoDKmlisobz77eb9hy41oV0cLv3shrq8
 P+V9GyezVuPp04Hhly8rZyQ26yaTryR/YK/hJspX+zVex9jBSgqYzbuyVTltG9MU5Mc=
X-Gm-Gg: AZFdTZcDa7YePrVUnRuneBtjkOONOeti/20hrmVK4qjruDF3rad7i82kQ0ScqrO4vEe
 TjU3UOeFBAia1EO1GPjSJkefNHppFh8M7kPcVjsMcDTYNcXmwdp9S7mxt7FIAc4uy0Djwcfo7bz
 6txSVen51/eqFNsuvV+Xvt9VkPTqpCPkiTPYIyV4Vear3Ae8pMa1gRO+jzBBeAzRHrm44A9i8SD
 k7wJIZ58CktPHjrIFX6iEmxBhEOmOiOF8MWTy01un5gMBvefmfrNsKhy74f88T/VCSSzjMJiVfT
 lfimYz9ELz3qLDpWNbjHjM/eq4Jg2HkmGdo7fPf9qHYaLyZW6ErWYGqKbA/UfNjJpGir2vRTft9
 73Gi9OIpsZB9UHthK2pwLnjLCyQfELiOgu1przzE8IxX2fAZH1BgfqwGjYrFmwJafrYpf+kOFOZ
 RbHsrVKhgUhowwdqE3eW2P2EBE3s4RHT/aX6tNyI3ZpEN1eQTRl7by65Mk6MGuVUAGk9FOxx/83
 OoHEmO/Wz+6cSojDYq0YJRg4fV9E0NPCG1bJuMQvnaHXDdT1De31eVOdGcJApnCWUfi/cF+v1rV
 z8dPl928vKP6wcvG6DFFL6lw5jY9m1cgeOp4ylHMiEVC/ftDhgYUFr38/lUCm/i7OfjUNsKnABA
 HDHu+37RJjDwsrFpQcaLfk1NIn6JTw5eSzMmkmDMFqjpji/su9q0wHR9+OI5YOvHH/YiUOHyUBU
 iyQ+XTHaTd6na5chcanJblaeCQyRpWrw==
X-Received: by 2002:a05:6830:2642:b0:862:b1cf:cdd5 with SMTP id
 46e09a7af769-863159c721cmr44117931a34.22.1796244725166; 
 Wed, 02 Dec 2026 12:52:05 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168c1bc5sm28761977a34.6.2026.12.02.12.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:52:04 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: ilias.apalodimas@linaro.org, casey.connolly@linaro.org, 
 u-boot@lists.u-boot-project.org, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261024174056.3529978-1-aswin.murugan@oss.qualcomm.com>
References: <20261024174056.3529978-1-aswin.murugan@oss.qualcomm.com>
Subject: Re: [PATCH v2] armv8: mmu: sync emergency page table attribute updates
Message-Id: <179624472452.1492653.18268261191499785943.b4-ty@konsulko.com>
Date: Wed, 02 Dec 2026 14:52:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 24 Oct 2026 23:10:56 +0530, Aswin Murugan wrote:

> mmu_change_region_attr_nobreak() updates only the primary page
> table, leaving the emergency page table with stale attributes.
> The emergency table is used temporarily while the primary page
> table is being updated.
> 
> As a result, speculative accesses can reach regions that were
> intended to be blocked in the primary table, leading to XPU
> violations.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] armv8: mmu: sync emergency page table attribute updates
      commit: b087acc3a35723739373fe074066cd17a95c123b
-- 
Tom


