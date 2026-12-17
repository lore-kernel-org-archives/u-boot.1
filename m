Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCB5606A688
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BKnuOrbm;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YvYNt53U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38A0360BB2;
	Thu, 17 Dec 2026 08:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id penUPx93wT9F; Thu, 17 Dec 2026 08:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2CFB860AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497696;
	b=bimJDH0lsN7G2RXQBEXj3XEadJWqEDFESJu/LwKWRPtUhl4xErexB9+grUiCToTeRxj5
	 6OEnNAQIOeWLjnxXLCUqVbxNDxya0fVJGyPcm8ksKNm0/1OJrXyDvUmWTPuWcUR+fmiSs
	 uthBMRkkggQzgC5sctjXqVklZe+1Fft5b+kRcitZCyxLeZkWFo6VpH0MOfbygOGaFLJzt
	 Gf2Qw2QKrkAtwH7cK60ysVv/+Bk7aTVNQDEu76Y1pumHQZfbcqzWvoIswjsPWJfB5T2vb
	 iSHB+hH3QUXGlPEo0JFUGw0npViC2+dipYu99LuSsWp5FH8wrktPX6tPF9eEwNLKINw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1gNx6Vx3fjGXZR9uOzujUJDuHRmCHZwXCRzz0rCxS2g=;
	b=OF6+h7O39nUOGfbRMTS0vxsLh/2u1YKVDNudxQKCurB3CG0szLJQfMSBe/VRZQeELrZh
	 ju403odjXykV18JamADgTdWv+qKXPKmjPZa8Ot/sQ9wQZ3ygtNPzQS/Qvw0sWbXxWYkbZ
	 VDorMQ/Pql5BsCJ7Re70aleI05NkdC9rufVKg4Kl7mh24/+kiNJkpV8tluCaA7fDI3iS7
	 Oba1phXZSGGri7dbAlA411kNgVvqKSCuiBYgrDmzir6l0j0hq+5/F7UcxsSEcvfFQ0TK7
	 riSTAzB/a8Ysq3vI3ZGHe1DwTG/UdF6CCEcejrc2D49P5k840adOvZkStisDupC7FEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YvYNt53U;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497696;
	bh=1gNx6Vx3fjGXZR9uOzujUJDuHRmCHZwXCRzz0rCxS2g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BKnuOrbmO/63wxsYgeathC9RIpFAJ64jbGOAry1cRvIuahz28Z7aWlRw6B8CzfqSg
	 COnhWONmFeyeFeWzKdN0FyOLh2KCDsIz2IFl8ZHPBpCi2mdS25SiHmBIWKOImD7XyR
	 0hqNK62qjq/J4nk8o+DVMgToHeAMw0E+LftA0Fc+ZCE4EuLWOO3xIrZtYJ94RAFswU
	 I6dmxVvTpb82tg4s9ndJneFsn/ssozQ90EXapZKP0kkV0rj/JT/eL6VdbWZ263j5z5
	 jmznk1XNlSLDWECCT0yIr4pARx21qTpw1YNPDdi1qcSqxdYikdlhRjv21jFTG1Vciz
	 s++cTQgi+BjLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CFB860AC9;
	Thu, 17 Dec 2026 08:54:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 058091A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DFE2D60AC9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8JEwDvdQ9BEu for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A210360884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=YvYNt53U
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A210360884
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:49 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ebf0a48c3aso239478f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797497688; x=1798102488;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1gNx6Vx3fjGXZR9uOzujUJDuHRmCHZwXCRzz0rCxS2g=;
 b=YvYNt53ULM163xwBK4q3/a2bDU9sqnB8pWg9IyfW4E1Kku6kDKxps/RPW5WdleZGax
 92MUeLB5HmztJ4WXVl20kUsM/vW/HUM0gfeRdx0DtN0qYigkbWst0gCI8DMEyn0hYdDN
 lV82VhJy6FD/kKqOGFdUdMcMXVYNjY9cgXEdbkcnGhIrjErl+V+LPPwQqcOuoMHjST08
 xhbnLYbU7gQZLHnNJrOXN7Uihob36LvMvHvDHtj9RcEuYVeI2+e3lHNSzkt9H1+rYUMd
 T3/FF2QQHRVVLnix5a8dxXYJEJpkg5RdsPgLPTix4T62INuMun3FPgN6WAXIaeXW2Pzi
 xWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797497688; x=1798102488;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1gNx6Vx3fjGXZR9uOzujUJDuHRmCHZwXCRzz0rCxS2g=;
 b=0AnhF2F7nZWRQRk75bh2alUMug+wMXt0v0JAm3KsmGwERIKIM4gABmpgPqdMuhmJuX
 HbiZHihQSBINfDjVQcMJAo+y3shXd6giIB41aTWGzEVwCSt0qqwVkg/zgug3ZlXGwyfR
 HcKedRqVwoCSIy7M8LU403RwDZPtKK61iDeStYisPZ34mlMsthTOh5ZIQm4FMWHzQq+4
 OBZq7L/cXdMbI0M9sW3MIjxF+xHkA+t6S/ct4jZzO2fZ3DzSdyY6PXgpIGI/9kUIipBR
 jirfg3IzVHxZaB+DD1rd8xx0ymf5mRyc3z2HzXN+6k+BxW8i9FqM2EYhyxdfSUI3B2YZ
 3WLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFappyF7r+ooqjOfX8W94d7q17FPNxuqqvX0hC7OivDXaMRGSN9AcZHvfZS/vzPCAe7X7pFBhI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHYdRY0XD27WVD9x7PPSDd/aotj1rOJWVXteoLdUSvZtHKvW/HS
 6jTZCBsrKl5fHTBb03TYKHEcpfUrfR6mAoZ+24DKov0ZB/q6c3W6dMM+euId90nSByY=
X-Gm-Gg: AZFdTZfU62p0MLqiyzgzpB87S8EMO8Nk5TARrFNSgXEhfSphLDhkmhXHdTrBB7D+oyj
 myBxI0MdwwoeVNkd9qR4j1dKyP+mwsPGNphwH5RCJyMZt2dtadEQMPsl0SUGroijwWiMSBJdcEy
 0f5ZnPiWpRBwnNrZN3KXMCfRlUieMdyGVAxUL1apR9CCos2VY87HUoQ74dbtu3jh5n866ETiOVs
 Mpym7nRszPKUJoPgVrvw/I8yeJDGurdXHbsvqvv3qXzI+z5RCHK4umsRZEzS2KOpR5bLCTkrKtx
 /zsjQDVyZ3PpRVnmG0GSL1L9sJtVL/fjVNWk7WMHk+DGlHWWZbtU+v/bqavRtZUiX8ghFx2zodM
 A/3RsJzyQC6fs8pzRwtIl5xcJUiLBLMzHCEu/ODT06AhmBDw0YMmfOfbxjMJVmEtxNjNBADH4ZC
 oowRmF7DPnvXlhQF23UrH69iIL7PSSnTSgsgq8rPVIuLs097DekMhrEmghlh7MPLtlITdNk0gqY
 g06dAhG8tpWAuVm9qYfAabA3IrOEtyg9ZlVTjRFqYlfbB8ytBvgd+Z60LdfSzxZMVIQjxiXKnh3
 HWVeEXwqd3s73Mr0mc6E54yV9okD2UQDmE7tfjbERr/7pf8Xx1oE/JMFpSsFBCYpSC/IEjY=
X-Received: by 2002:adf:e013:0:10b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4ec1d0dc5cbmr1548606f8f.25.1797497687905; 
 Thu, 17 Dec 2026 00:54:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm11086360f8f.41.2026.12.17.00.54.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:54:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Zhikang Zhang <zhikang.zhang@nxp.com>, Wenbin Song <wenbin.song@nxp.com>, 
 Alexey Charkov <alchark@flipper.net>
Cc: Tom Rini <trini@konsulko.com>, 
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>
In-Reply-To: <20261113-nvme-fixes-v1-0-a181c72f40e7@flipper.net>
References: <20261113-nvme-fixes-v1-0-a181c72f40e7@flipper.net>
Subject: Re: (subset) [PATCH 0/3] nvme: Fix command timeouts
Message-Id: <179749768738.538576.13464740588933436072.b4-ty@b4>
Date: Thu, 17 Dec 2026 09:54:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 13 Nov 2026 16:00:14 +0400, Alexey Charkov wrote:
> A Rock 5B with a Kingston NV-series disk does not boot from it, because
> the disk takes up to 3.2s to complete its first read after power-on.
> 
> The driver means to wait 30s for I/O commands, as Linux does, but
> scales the timeout by tenths of a second, so it gives up after 3s and
> the GPT probe fails. The completion then posted for the timed-out read
> is mistaken for the completion of the next command, the DOS probe of the
> same sector, which then sees the protective MBR and records the disk as
> a single DOS partition of type 0xee. From then on, every command gets the
> completion of the one before it.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme (u-boot-nvme-next)

[1/3] nvme: Wait for commands in seconds, not tenths of seconds
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme/-/commit/9c85c6789db3a9c72a153d90082bbdbbabb5199e
[2/3] nvme: Consume completion queue entries in one place
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme/-/commit/c9131ca8678cb1b9e1a17d210c4cdb5916ac8bb7

-- 
Neil

