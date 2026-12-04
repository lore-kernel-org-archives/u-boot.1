Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B625606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YS9ACTyl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PSn3cF8n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C2B661C42;
	Fri,  4 Dec 2026 14:31:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fclSfuNyzH8M; Fri,  4 Dec 2026 14:31:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 858256ECC1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394702;
	b=RfXWaFiBVPzTQSl15rvBTMTAWTH61z9KA9DRMnMWiZGy4kaOqKnx3QVbH2PezCM/+bjm
	 yu5J7ue9wvTbO+TCorl328vCi+95vo8EBu/y+8bMU/6xBHUNlPiCRgzyEHQyRvmICMF85
	 bpObN9m7MTvUerD4rhG4DjdhWpXGP9D5gUSM6jOAzKUT65Se2e6iBelAT8P49TaTv2n2s
	 LzHRqSr1b/MjlunadAwzC8ldUYmlZKGURninOleJMY8YlDJytngT9GsWdYzF5dO/bcB/S
	 dFSCLwaPufKtfE6lQWmf9EP4/aX6Euf8Ia1glZqm/RmvJax/p/PkI5jmx7nYw2jQ3xQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UOm188Xq5uNZxENV20D/pVUExHRlskVxY5nVTrELaYg=;
	b=O3s8ftv/cTCJ0PTMdH58D6x+7xup7d02HG9a1Buy58Y4wHslDJQDhdb+G9OOO3f8VL97
	 bwIy6owwZqmz4Bj6AH9XovFZgywkooOLHyaKOtOYT1/8pG9w/pCQWz0YFO24b34wXtMvY
	 ffGdf3zAe6AZ4oT46KmDPDQcHEsAF/rRD5qfl6Dq3gpsOR2ED58Gl1HOixXSiX5pbGR42
	 h0dNHswFHVL7+uOuoIrYIf9QtNYJ6e4jXL7kzJPZFAWd2+8Ufnfv4sLy9hprvInBy80qD
	 qhggm4T4Cv5E/2scYt9fYgZlilvR9lN31ObEFg1Q/IwPmvnwSV9+B1XqtNAusY7Z2kg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PSn3cF8n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394702;
	bh=UOm188Xq5uNZxENV20D/pVUExHRlskVxY5nVTrELaYg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YS9ACTylbKPl4kBaAWyFxfKSp6VX5BmC9U0JCVyxtX8xzSusHaNXXa+THDcXqErnj
	 j06vuzUkvS79JB8s0JV5TuVoy5AjbCvlpKW/mfbqtiL1obpAQfZ4l8gFckKIkea3NF
	 9coJ7MNjFD8r5kSC8UjWjNpfl/wh2uYBzDa+vSO4bVkhlmIoJUs4r6eNUAs++O3Ghj
	 n6sZ6UtUQ8kkQD0OALu4d9cqvqsLgd2YmkXS6siwrRdyuBqgTnFvq/gzbpt1gOffvn
	 tcObEwd/BKwzaehDrigaAsDOKZ3AudNUPOJRQf1cwRWun7IRqVLvB7EQqZTc0Soj4G
	 cVY7Oc8mVVcUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 858256ECC1;
	Fri,  4 Dec 2026 14:31:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D12FA11
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C20F61C5F
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hzoGIQfHLF0p for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9669661C98
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=PSn3cF8n
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9669661C98
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:32 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso780854f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394690; x=1796999490;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UOm188Xq5uNZxENV20D/pVUExHRlskVxY5nVTrELaYg=;
 b=PSn3cF8nji9UGF8Q1Dnle9rWELl2xW5HBFp+m3AKXIkK3v+KYUQRCHFXpGTUPNyQvi
 nyXxJ+QNfSV63R6pXjpwQemAqwD2O8Uoa4lWrufTzqWx767oKc4PfdOMdPYoVyKIdCPl
 C5edbvYlVAahBTgrvsTQx26JFmvQh7fiVEUpHGJfXaihYg2E8wE2znZF+B39WTXS6mu4
 hVmzR0ka6SX8J1t/UxwMcZmKcbPhCOprzuWCbrax8p3yOj/vbwYXjw+NhO3LNSLXSD3k
 pNphEMzKEB5QkeGSlyiiIeZ9NNvDTThk6kpRn9zlcDkgCc1tn2FaI028ghWiLbhfPbOe
 3L3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394690; x=1796999490;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UOm188Xq5uNZxENV20D/pVUExHRlskVxY5nVTrELaYg=;
 b=0xPOuMpxD4ijfDQ/aknBYRpkseUQo+FOtawz79wmsf9kPZXD16lr02kVbY0NKS/1Ib
 Q7zAWDOQx/jxWHuXGjfcUKH1RQbp2R0/AtZOm5FluTiG7VvTUVQXWQp6C8lCQO8WQlG6
 tfX+CpiC0Cv7y58BHmmHmYM/02yrdnFalgikqYbq5wOGh+g9UxHX/awLCbGleemG2xI1
 MvRLbt+hDjvSR+f6r6mR70hHWC9OsE1fK4TO30YOPZWpVAFX56sZ5qCfdigoL3FTDihl
 2owRk5NLsaAZZnXl8WH3Nn1Pl81si/6cnPVUQN+edDxAxX8kqp977ciHYfOHgjGPz4/L
 /KEg==
X-Forwarded-Encrypted: i=1;
 AL+hErFcTw5PCBUPEuwopeAZG1jESxsIO3gPsapkY1ac/07UlyDu+u8yoYDvl6vnyu82PluxDVivu10=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE4v2hBKh8GT/uFDG14yfDgX1pHaT6LrmAt/eT1H+l5JNgPphJK
 o/D0+lnV5fiL2nDtcytC2VcD4+V6AjIoEEW5mKKw0mQ8x+oetepx2bLeWkFr0X9Ma6w=
X-Gm-Gg: AZFdTZeBvmAkej7fQzuD3/0O/aBmcOCPH71JF1bjsSwgHuD0DITXJdJG7DtI1kKYMiq
 O2nA0zcaQGLwMmIxYAZh4wA55HxhYWHlqEC8M9W2pqMT2aukE+XGsRFo8/4ZumE00Xo+h7mkPLt
 DV+URS+ZxR7U+ghVldDZ15aUFtQu2WZBO25j+UdFWAiqhapOrzQ5jDXB/sosnG6QK+1YPy8dkC+
 rWsyeCkmx7V9RzMcefcyIMiZXUJMjpjO4Hfa/aQjdUGTayXo6wezOhy0Y/OQF965PNiz9oUJW8Q
 JbeA7VcVMuFtMdDMBtCz2cZXxgMs/GajAY486idSM4KyhuM1uZ5Ap22hj5Cu89OWMew2rqv/Fmi
 pfG7FzZeyX1fJECzRmYFi+9q34ZRtIz+gL8AAAURXUkbuZE9tOjB7nS9+q8wAS1Foya7aRMQaen
 pl5Hg1JtsRuBc4qETWWkc+I57+3b57Uz7MWQOa3v7XjkahmY9RhRkkzYlKKxf7yYRsrw49DyhpM
 zCyyR9MXYmAoImM5Hy0Lt3Dlm9IuBf+lEMuBzd0aLlLTvLUaM3NU9KsEPL5RAGQOLHXO5kwBdjS
 qxSJ2qi7j5gVuH240O3fmvShBgepekIWn6a3rac6nFd4NgFkCms=
X-Received: by 2002:a5d:5f51:0:b0:48e:69ff:ba36 with SMTP id
 ffacd0b85a97d-4d1ea1d4b6emr4324964f8f.28.1796394690442; 
 Fri, 04 Dec 2026 06:31:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 07/11] test: dm: exercise Fastboot UDP sequencing
 and retries
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-7-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-7-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467890.4144025.4686993337874473662.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=438;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Z8omR6tCjCfB4OnhBOKDp7edDArfBZ1lco4lRMYz92w=;
 b=7DRKxmHYBqBgdXVr/+NOxtFgKS667qIfhX89WcUOQYy90oqF4/HoU15uQmLg9vtviDoWf+B/6
 bmMdxUsrBTXB1FWcoAnCJD5F7dHavODRsYttZ0+UhzfmFW81n8GVQ8V
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:48 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> Check negotiated packet sizes, duplicate reads, Query between retries,
> and a failed final reply. Exercise fragmented downloads and replacement
> sessions, including a new Init while the original client is getting
> progress replies.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
